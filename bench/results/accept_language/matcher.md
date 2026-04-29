# AcceptLanguage.Matcher Benchmark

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
| simple (1 range x 4 tags) | 5.2 M | 192.27 ns | 167.0 ns | 292.0 ns | 752.0 B |
| browser (4 ranges x 7 tags) | 2.51 M | 398.26 ns | 375.0 ns | 542.0 ns | 1.82 KB |
| complex (7 ranges x 10 tags) | 1.22 M | 818.75 ns | 750.0 ns | 1.08 μs | 3.34 KB |
| no match (5 ranges x 10 tags) | 1.12 M | 896.04 ns | 875.0 ns | 1.13 μs | 2.24 KB |
| many (15 ranges x 20 tags) | 958.51 K | 1.04 μs | 1.0 μs | 1.42 μs | 5.38 KB |
