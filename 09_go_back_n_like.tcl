# Experiment 9: Go-Back-N-like behavior
# TCP Reno with a bounded sender window is used as an approximation of
# cumulative-ACK/Go-Back-N behavior. A link failure is introduced to
# trigger retransmissions.
set ns [new Simulator]
set tr [open exp9.tr w]
set nm [open exp9.nam w]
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
$ns duplex-link $n0 $n1 2Mb 10ms DropTail
$ns duplex-link $n1 $n2 512Kb 30ms DropTail
$ns queue-limit $n1 $n2 8
set tcp [new Agent/TCP/Reno]
set sink [new Agent/TCPSink]
$ns attach-agent $n0 $tcp
$ns attach-agent $n2 $sink
$ns connect $tcp $sink
$tcp set window_ 8
$tcp set maxcwnd_ 8
$tcp set packetSize_ 500
$tcp set fid_ 1
set ftp [new Application/FTP]
$ftp attach-agent $tcp
# Force loss by bringing the bottleneck link down temporarily.
$ns rtmodel-at 3.0 down $n1 $n2
$ns rtmodel-at 3.8 up $n1 $n2
$ns at 0.5 "$ftp start"
$ns at 7.0 "$ftp stop"
$ns at 7.5 "finish"
$ns run
