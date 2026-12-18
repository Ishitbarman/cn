# NS-2 Computer Network Lab

The 12 Tcl programs from the Computer Network Laboratory NS-2 manual, one file per experiment.

| # | File | Topic |
|---|------|-------|
| 1 | `01_point_to_point.tcl` | 3-node point-to-point network |
| 2 | `02_ping_congestion.tcl` | Ping over a congested 6-node topology |
| 3 | `03_ethernet_lan_cwnd.tcl` | Ethernet LAN and congestion window |
| 4 | `04_token_ring.tcl` | Token Ring (ring topology, emulated) |
| 5 | `05_token_ring_star.tcl` | Token Ring (star topology, emulated) |
| 6 | `06_token_bus.tcl` | Token Bus (emulated) |
| 7 | `07_stop_and_wait_like.tcl` | Stop-and-Wait |
| 8 | `08_sliding_window.tcl` | Sliding Window |
| 9 | `09_go_back_n_like.tcl` | Go-Back-N |
| 10 | `10_simple_ess_like_wireless.tcl` | ESS-like wireless LAN |
| 11 | `11_gsm_style.tcl` | GSM-style cellular model |
| 12 | `12_cdma_equivalent.tcl` | CDMA-equivalent shared channel |

Run with NS-2.35:

```sh
ns 01_point_to_point.tcl
```

## Notes

- All 12 scripts run to completion on the Ubuntu 18.04 `ns2` package.
- Experiment 1 as printed records no drops: the direct `n0`-`n2` link bypasses the bottleneck. Delete `$ns duplex-link $n0 $n2 10Mb 10ms DropTail` to see drops.
- Experiment 12 as printed records no drops: three users offer about 614 Kb/s to a 1 Mb/s link.
- The AWK and Gnuplot helper files mentioned in the manual are not included.
