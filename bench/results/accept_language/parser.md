# AcceptLanguage.Parser Benchmark

> Generated on 2026-04-24

## System

| Property | Value |
|---|---|
| Elixir | 1.19.5 |
| Erlang/OTP | 28.4.1 |
| OS | macOS |
| CPU | Apple M4 Max |
| Cores | 16 |
| RAM | 48 GB |
| JIT | yes |

## Results

| Scenario | ips | average | median | 99th % | memory |
|---|---|---|---|---|---|
| simple (1 entry) | 7.4 M | 135.05 ns | 125.0 ns | 250.0 ns | 288.0 B |
| browser (4 entries) | 1.52 M | 656.48 ns | 625.0 ns | 1.42 μs | 1.27 KB |
| complex (7 entries) | 867.13 K | 1.15 μs | 1.08 μs | 2.21 μs | 2.23 KB |
| many (15 entries) | 279.47 K | 3.58 μs | 3.17 μs | 7.5 μs | 5.2 KB |
