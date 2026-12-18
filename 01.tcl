# Experiment 1: 3-node point-to-point network
# Vary the bottleneck bandwidth: 256Kb, 512Kb, 1Mb, 2Mb
set ns [new Simulator]
set tr [open exp1.tr w]
set nm [open exp1.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
set n0 [$ns node]
set n1 [$ns node]
set n2 [$ns node]
$ns duplex-link $n0 $n1 10Mb 10ms DropTail
$ns duplex-link $n1 $n2 512Kb 20ms DropTail
$ns duplex-link $n0 $n2 10Mb 10ms DropTail
$ns queue-limit $n0 $n1 10
$ns queue-limit $n1 $n0 10
$ns queue-limit $n1 $n2 5
$ns queue-limit $n2 $n1 5
set udp0 [new Agent/UDP]
set null0 [new Agent/Null]
$ns attach-agent $n0 $udp0
$ns attach-agent $n2 $null0
$ns connect $udp0 $null0
$udp0 set fid_ 1
set cbr0 [new Application/Traffic/CBR]
$cbr0 set packetSize_ 1000
$cbr0 set interval_ 0.004
$cbr0 set random_ false
$cbr0 attach-agent $udp0
set udp1 [new Agent/UDP]
set null1 [new Agent/Null]
$ns attach-agent $n2 $udp1
$ns attach-agent $n0 $null1
$ns connect $udp1 $null1
$udp1 set fid_ 2
set cbr1 [new Application/Traffic/CBR]
$cbr1 set packetSize_ 1000
$cbr1 set interval_ 0.004
$cbr1 set random_ false
$cbr1 attach-agent $udp1
$ns at 0.5 "$cbr0 start"
$ns at 0.5 "$cbr1 start"
$ns at 8.0 "$cbr0 stop"
$ns at 8.0 "$cbr1 stop"
$ns at 8.5 "finish"
$ns run
