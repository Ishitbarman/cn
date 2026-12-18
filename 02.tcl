# Experiment 2: Ping over a 6-node topology with congestion
set ns [new Simulator]
set tr [open exp2.tr w]
set nm [open exp2.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
for {set i 0} {$i < 6} {incr i} {
   set n($i) [$ns node]
}
# Two access links feed a narrow bottleneck link n2-n3.
$ns duplex-link $n(0) $n(2) 5Mb 10ms DropTail
$ns duplex-link $n(1) $n(2) 5Mb 10ms DropTail
$ns duplex-link $n(2) $n(3) 512Kb 20ms DropTail
$ns duplex-link $n(3) $n(4) 5Mb 10ms DropTail
$ns duplex-link $n(3) $n(5) 5Mb 10ms DropTail
$ns queue-limit $n(2) $n(3) 5
set p0 [new Agent/Ping]
set p1 [new Agent/Ping]
$ns attach-agent $n(0) $p0
$ns attach-agent $n(5) $p1
$ns connect $p0 $p1
$p0 set packetSize_ 500
$p1 set packetSize_ 500
$p0 set class_ 1
$p1 set class_ 1
Agent/Ping instproc recv {from rtt} {
   $self instvar node_
   puts "Node [$node_ id] received ping reply from $from with RTT = $rtt ms"
}
# Background congestion using UDP/CBR from n1 to n4.
set udp [new Agent/UDP]
set sink [new Agent/Null]
$ns attach-agent $n(1) $udp
$ns attach-agent $n(4) $sink
$ns connect $udp $sink
set cbr [new Application/Traffic/CBR]
$cbr set packetSize_ 1000
$cbr set interval_ 0.002
$cbr set random_ false
$cbr attach-agent $udp
$udp set fid_ 2
proc sendPings {} {
   global ns p0 p1 count
   if {$count < 25} {
      $p0 send
      $p1 send
      incr count
      $ns at [expr [$ns now] + 0.20] "sendPings"
   }
}
set count 0
$ns at 0.5 "$cbr start"
$ns at 0.8 "sendPings"
$ns at 5.5 "$cbr stop"
$ns at 6.0 "finish"
$ns run
