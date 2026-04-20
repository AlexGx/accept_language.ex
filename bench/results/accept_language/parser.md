# AcceptLanguage.Parser Benchmark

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
| simple (1 entry) | 2.66 M | 376.34 ns | 333.0 ns | 459.0 ns | 248.0 B |
| browser (4 entries) | 655.48 K | 1.53 μs | 1.29 μs | 2.42 μs | 1.11 KB |
| complex (7 entries) | 373.22 K | 2.68 μs | 2.46 μs | 3.5 μs | 1.95 KB |
| many (15 entries) | 168.56 K | 5.93 μs | 5.58 μs | 35.21 μs | 4.58 KB |
