# Experiment 10: Simple ESS-like wireless LAN
# Two AP-like fixed nodes and four stations are placed in one wireless
# infrastructure scenario. NS-2.35 stock wireless models do not implement
# full 802.11 ESS association/roaming; this script models an ESS-like
# multi-AP scenario for packet-transmission study.
set ns [new Simulator]
set tr [open exp10.tr w]
set nm [open exp10.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
set chan [new Channel/WirelessChannel]
set prop [new Propagation/TwoRayGround]
set topo [new Topography]
$topo load_flatgrid 500 500
create-god 6
$ns node-config -adhocRouting AODV \
   -llType LL \
   -macType Mac/802_11 \
   -ifqType Queue/DropTail/PriQueue \
   -ifqLen 50 \
   -antType Antenna/OmniAntenna \
   -propType Propagation/TwoRayGround \
   -phyType Phy/WirelessPhy \
   -channel $chan \
   -topoInstance $topo \
   -agentTrace ON \
   -routerTrace ON \
   -macTrace ON \
   -movementTrace ON
for {set i 0} {$i < 6} {incr i} {
   set n($i) [$ns node]
   $n($i) random-motion 0
}
# AP-like nodes: n2 and n3. Stations: n0,n1,n4,n5.
$n(2) set X_ 150.0
$n(2) set Y_ 250.0
$n(3) set X_ 350.0
$n(3) set Y_ 250.0
$n(0) set X_ 100.0
$n(0) set Y_ 220.0
$n(1) set X_ 100.0
$n(1) set Y_ 280.0
$n(4) set X_ 400.0
$n(4) set Y_ 220.0
$n(5) set X_ 400.0
$n(5) set Y_ 280.0
# One station moves from AP1 region toward AP2 region.
$ns at 4.0 "$n(0) setdest 350.0 220.0 10.0"
set udp [new Agent/UDP]
set null [new Agent/Null]
$ns attach-agent $n(0) $udp
$ns attach-agent $n(5) $null
$ns connect $udp $null
$udp set fid_ 1
set cbr [new Application/Traffic/CBR]
$cbr set packetSize_ 512
$cbr set interval_ 0.05
$cbr set random_ false
$cbr attach-agent $udp
$ns at 1.0 "$cbr start"
$ns at 9.0 "$cbr stop"
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
$ns at 10.0 "finish"
$ns run
