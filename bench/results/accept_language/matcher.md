# AcceptLanguage.Matcher Benchmark

> Generated on 2026-04-20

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
| simple (1 range x 4 tags) | 4.23 M | 236.48 ns | 208.0 ns | 416.0 ns | 816.0 B |
| browser (4 ranges x 7 tags) | 2.03 M | 492.03 ns | 458.0 ns | 708.0 ns | 1.93 KB |
| no match (5 ranges x 10 tags) | 910.75 K | 1.1 μs | 1.13 μs | 1.46 μs | 2.4 KB |
| complex (7 ranges x 10 tags) | 855.19 K | 1.17 μs | 1.17 μs | 1.58 μs | 3.49 KB |
| many (15 ranges x 20 tags) | 768.16 K | 1.3 μs | 1.29 μs | 1.83 μs | 5.69 KB |
