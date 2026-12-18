# Experiment 3: Ethernet LAN with multiple traffic sources
# Congestion window is sampled periodically and written to cwnd*.dat
set ns [new Simulator]
set tr [open exp3.tr w]
set nm [open exp3.nam w]
set cw1 [open cwnd1.dat w]
set cw2 [open cwnd2.dat w]
$ns trace-all $tr
$ns namtrace-all $nm
proc finish {} {
   global ns tr nm cw1 cw2
   $ns flush-trace
   close $tr
   close $nm
   close $cw1
   close $cw2
   exit 0
}
for {set i 0} {$i < 6} {incr i} {
   set n($i) [$ns node]
}
# Shared Ethernet LAN.
set lan [$ns newLan "$n(0) $n(1) $n(2) $n(3) $n(4) $n(5)" 1Mb 10ms LL Queue/DropTail MAC/Csma/Cd Channel]
# TCP flow 1: n0 -> n4
set tcp1 [new Agent/TCP/Reno]
set sink1 [new Agent/TCPSink]
$ns attach-agent $n(0) $tcp1
$ns attach-agent $n(4) $sink1
$ns connect $tcp1 $sink1
$tcp1 set fid_ 1
$tcp1 set packetSize_ 1000
set ftp1 [new Application/FTP]
$ftp1 attach-agent $tcp1
# TCP flow 2: n1 -> n5
set tcp2 [new Agent/TCP/Reno]
set sink2 [new Agent/TCPSink]
$ns attach-agent $n(1) $tcp2
$ns attach-agent $n(5) $sink2
$ns connect $tcp2 $sink2
$tcp2 set fid_ 2
$tcp2 set packetSize_ 1000
set ftp2 [new Application/FTP]
$ftp2 attach-agent $tcp2
proc plotWindow {tcp file} {
   global ns
   set now [$ns now]
   set cwnd [$tcp set cwnd_]
   puts $file "$now $cwnd"
   $ns at [expr $now + 0.05] "plotWindow $tcp $file"
}
$ns at 0.5 "$ftp1 start"
$ns at 1.0 "$ftp2 start"
$ns at 9.0 "$ftp1 stop"
$ns at 9.0 "$ftp2 stop"
$ns at 0.5 "plotWindow $tcp1 $cw1"
$ns at 0.5 "plotWindow $tcp2 $cw2"
$ns at 10.0 "finish"
$ns run
