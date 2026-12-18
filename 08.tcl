# Experiment 8: Sliding Window
# Compare window sizes 4, 8 and 16 by changing window_ and maxcwnd_.
set ns [new Simulator]
set tr [open exp8.tr w]
set nm [open exp8.nam w]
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
$ns duplex-link $n0 $n1 2Mb 20ms DropTail
$ns queue-limit $n0 $n1 20
set tcp [new Agent/TCP/Reno]
set sink [new Agent/TCPSink]
$ns attach-agent $n0 $tcp
$ns attach-agent $n1 $sink
$ns connect $tcp $sink
$tcp set window_ 8
$tcp set maxcwnd_ 8
$tcp set packetSize_ 500
$tcp set fid_ 1
set ftp [new Application/FTP]
$ftp attach-agent $tcp
set cw [open cwnd8.dat w]
proc plotWindow {tcp file} {
   global ns
   set now [$ns now]
   puts $file "$now [$tcp set cwnd_]"
   $ns at [expr $now + 0.05] "plotWindow $tcp $file"
}
$ns at 0.5 "$ftp start"
$ns at 0.5 "plotWindow $tcp $cw"
$ns at 8.0 "$ftp stop"
$ns at 8.5 "finish"
proc finish {} {
   global ns tr nm cw
   $ns flush-trace
   close $tr
   close $nm
   close $cw
   exit 0
}
$ns run
