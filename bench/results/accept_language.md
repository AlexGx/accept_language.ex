# AcceptLanguage.negotiate/2 Benchmark

> Generated on 2026-04-29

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
| simple | 2.94 M | 340.1 ns | 291.0 ns | 500.0 ns | 1.02 KB |
| browser | 834.27 K | 1.2 μs | 1.0 μs | 2.42 μs | 3.09 KB |
| no match | 570.77 K | 1.75 μs | 1.54 μs | 3.25 μs | 3.84 KB |
| complex | 436.92 K | 2.29 μs | 1.96 μs | 5.42 μs | 5.57 KB |
| many (15 langs) | 224.36 K | 4.46 μs | 3.75 μs | 20.42 μs | 10.83 KB |
