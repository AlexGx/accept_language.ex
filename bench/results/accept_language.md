# AcceptLanguage.negotiate/2 Benchmark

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
| simple | 1.64 M | 611.02 ns | 542.0 ns | 958.0 ns | 1.04 KB |
| browser | 462.9 K | 2.16 μs | 1.96 μs | 3.79 μs | 3.04 KB |
| no match | 322.8 K | 3.1 μs | 2.88 μs | 5.38 μs | 3.8 KB |
| complex | 241.91 K | 4.13 μs | 3.83 μs | 7.96 μs | 5.45 KB |
| many (15 langs) | 136.2 K | 7.34 μs | 7.04 μs | 31.46 μs | 10.52 KB |
