# NS-2 Computer Network Lab

The 12 Tcl programs from the Computer Network Laboratory NS-2 manual, one file per experiment.

| # | File | Topic |
|---|------|-------|
| 1 | `01.tcl` | 3-node point-to-point network |
| 2 | `02.tcl` | Ping over a congested 6-node topology |
| 3 | `03.tcl` | Ethernet LAN and congestion window |
| 4 | `04.tcl` | Token Ring (ring topology, emulated) |
| 5 | `05.tcl` | Token Ring (star topology, emulated) |
| 6 | `06.tcl` | Token Bus (emulated) |
| 7 | `07.tcl` | Stop-and-Wait |
| 8 | `08.tcl` | Sliding Window |
| 9 | `09.tcl` | Go-Back-N |
| 10 | `10.tcl` | ESS-like wireless LAN |
| 11 | `11.tcl` | GSM-style cellular model |
| 12 | `12.tcl` | CDMA-equivalent shared channel |

Run with NS-2.35:

```sh
ns 01.tcl
```

## Notes

- All 12 scripts run to completion on the Ubuntu 18.04 `ns2` package.
- Experiment 1 as printed records no drops: the direct `n0`-`n2` link bypasses the bottleneck. Delete `$ns duplex-link $n0 $n2 10Mb 10ms DropTail` to see drops.
- Experiment 12 as printed records no drops: three users offer about 614 Kb/s to a 1 Mb/s link.
- The AWK and Gnuplot helper files mentioned in the manual are not included.
