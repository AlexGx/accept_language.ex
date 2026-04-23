# AcceptLanguage.Parser Benchmark

> Generated on 2026-04-23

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
| simple (1 entry) | 7.45 M | 134.25 ns | 125.0 ns | 209.0 ns | 288.0 B |
| browser (4 entries) | 1.57 M | 638.04 ns | 625.0 ns | 834.0 ns | 1.27 KB |
| complex (7 entries) | 883.64 K | 1.13 μs | 1.08 μs | 1.5 μs | 2.23 KB |
| many (15 entries) | 355.22 K | 2.82 μs | 2.75 μs | 3.54 μs | 5.2 KB |
