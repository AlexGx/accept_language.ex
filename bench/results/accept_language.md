# AcceptLanguage.negotiate/2 Benchmark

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
| simple | 2.89 M | 346.39 ns | 291.0 ns | 542.0 ns | 1.02 KB |
| browser | 814.86 K | 1.23 μs | 1.0 μs | 2.42 μs | 3.09 KB |
| no match | 561.3 K | 1.78 μs | 1.5 μs | 3.17 μs | 3.84 KB |
| complex | 425.04 K | 2.35 μs | 1.92 μs | 5.04 μs | 5.57 KB |
| many (15 langs) | 222.36 K | 4.5 μs | 3.75 μs | 18.67 μs | 10.83 KB |
