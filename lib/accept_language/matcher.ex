# SPDX-License-Identifier: MIT

defmodule AcceptLanguage.Matcher do
  @moduledoc false

  # Implements the Basic Filtering matching scheme defined in
  # RFC 4647 Section 3.3.1. Takes parsed language preferences (from `Parser`)
  # and determines the optimal language choice from a set of available languages.
  #
  # ... (Matching process and Internal module docs remain the same) ...

  @wildcard "*"
  @hyphen_byte ?-

  @doc """
  Finds the best matching language from available options.

  ## Algorithm
  1. Partition ranges in a single pass: excluded (q=0) vs preferred (q>0)
  2. Sort preferred ranges by descending quality value
  3. Compute the explicit preferred list (preferred minus wildcard)
  4. Validate, downcase, and filter available tags matching excluded ranges
  5. Iterate preferred ranges in descending quality order to find a match
  6. Return `nil` if no acceptable match exists

  ## Complexity
  Time: O(n log n + p x a) where n = length(languages_range),
  p = preferred count, a = available count. Since typical headers have
  2–5 ranges and applications support 5–20 locales, list overhead is kept
  minimal by relying on fast linear scans rather than allocating Maps/Sets.
  Space: O(n + a)
  """
  @spec call([{String.t(), non_neg_integer()}], [atom()]) :: atom() | nil
  def call(languages_range, available_langtags)
      when is_list(languages_range) and is_list(available_langtags) do

    {excluded, preferred_reversed, has_wildcard} =
      Enum.reduce(languages_range, {[], [], false}, fn
        {@wildcard, 0}, acc -> acc
        {tag, 0}, {exc, pref, hw} -> {[tag | exc], pref, hw}
        {@wildcard, _} = entry, {exc, pref, _hw} -> {exc, [entry | pref], true}
        entry, {exc, pref, hw} -> {exc, [entry | pref], hw}
      end)

    preferred =
      preferred_reversed
      |> Enum.reverse()
      |> Enum.sort_by(&elem(&1, 1), :desc)
      |> Enum.map(&elem(&1, 0))

    explicit = if has_wildcard, do: List.delete(preferred, @wildcard), else: preferred

    available_langtags
    |> drop_unacceptable(excluded)
    |> find_best_match(preferred, explicit)
  end

  # Validates, downcases, and filters available language tags.
  # Optimized using comprehensions for direct BEAM translation.
  @spec drop_unacceptable([atom()], [String.t()]) :: [{String.t(), atom()}]
  defp drop_unacceptable(available_langtags, []) do
    for tag <- available_langtags do
      (is_atom(tag) and tag != nil) ||
        raise ArgumentError, "language tag must be an atom, got: #{inspect(tag)}"

      {tag |> Atom.to_string() |> ascii_downcase(), tag}
    end
  end

  defp drop_unacceptable(available_langtags, excluded) do
    for tag <- available_langtags,
        (is_atom(tag) and tag != nil) ||
          raise(ArgumentError, "language tag must be an atom, got: #{inspect(tag)}"),
        downcased = tag |> Atom.to_string() |> ascii_downcase(),
        not Enum.any?(excluded, &prefix_match?(&1, downcased)) do
      {downcased, tag}
    end
  end

  @spec find_best_match([{String.t(), atom()}], [String.t()], [String.t()]) :: atom() | nil
  defp find_best_match(_available, [], _explicit), do: nil

  defp find_best_match(available, [@wildcard | rest], explicit) do
    case any_other_langtag(available, explicit) do
      {_downcased, original} -> original
      nil -> find_best_match(available, rest, explicit)
    end
  end

  defp find_best_match(available, [tag | rest], explicit) do
    case find_matching_tag(tag, available) do
      {_downcased, original} -> original
      nil -> find_best_match(available, rest, explicit)
    end
  end

  @spec find_matching_tag(String.t(), [{String.t(), atom()}]) :: {String.t(), atom()} | nil
  defp find_matching_tag(preferred_tag, available) do
    Enum.find(available, fn {downcased, _} ->
      prefix_match?(preferred_tag, downcased)
    end)
  end

  @spec any_other_langtag([{String.t(), atom()}], [String.t()]) :: {String.t(), atom()} | nil
  defp any_other_langtag(available, explicit) do
    Enum.find(available, fn {downcased, _} ->
      not matched_by_explicit?(downcased, explicit)
    end)
  end

  @spec matched_by_explicit?(String.t(), [String.t()]) :: boolean()
  defp matched_by_explicit?(tag, explicit) do
    Enum.any?(explicit, fn range ->
      range == tag or (byte_size(range) < byte_size(tag) and prefix_match?(range, tag))
    end)
  end

  @spec ascii_downcase(binary()) :: binary()
  defp ascii_downcase(<<>>), do: <<>>

  defp ascii_downcase(<<c, rest::binary>>) when c in ?A..?Z do
    <<c + 32, ascii_downcase(rest)::binary>>
  end

  defp ascii_downcase(<<c, rest::binary>>) do
    <<c, ascii_downcase(rest)::binary>>
  end

  @spec prefix_match?(String.t(), String.t()) :: boolean()
  defp prefix_match?(range, tag) when byte_size(range) == byte_size(tag) do
    range == tag
  end

  defp prefix_match?(range, tag) when byte_size(tag) > byte_size(range) do
    range_size = byte_size(range)

    binary_part(tag, 0, range_size) == range and
      :binary.at(tag, range_size) == @hyphen_byte
  end

  defp prefix_match?(_range, _tag), do: false
end
