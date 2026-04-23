# AcceptLanguage.negotiate/2 Benchmark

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
| simple | 2.95 M | 339.17 ns | 291.0 ns | 459.0 ns | 1.02 KB |
| browser | 592.83 K | 1.69 μs | 1.0 μs | 16.08 μs | 3.09 KB |
| no match | 568.52 K | 1.76 μs | 1.54 μs | 3.08 μs | 3.84 KB |
| complex | 439.9 K | 2.27 μs | 1.92 μs | 5.17 μs | 5.57 KB |
| many (15 langs) | 225.34 K | 4.44 μs | 3.75 μs | 20.25 μs | 10.83 KB |
