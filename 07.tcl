# Experiment 7: Stop-and-Wait-like protocol
# A TCP connection with window_=1 is used to model one outstanding segment
# at a time. This is an emulation for teaching purposes, not a native
# Stop-and-Wait ARQ implementation.
set ns [new Simulator]
set tr [open exp7.tr w]
set nm [open exp7.nam w]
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
$ns duplex-link $n0 $n1 512Kb 20ms DropTail
$ns queue-limit $n0 $n1 5
set tcp [new Agent/TCP/Reno]
set sink [new Agent/TCPSink]
$ns attach-agent $n0 $tcp
$ns attach-agent $n1 $sink
$ns connect $tcp $sink
$tcp set window_ 1
$tcp set maxcwnd_ 1
$tcp set packetSize_ 500
$tcp set fid_ 1
set ftp [new Application/FTP]
$ftp attach-agent $tcp
$ns at 0.5 "$ftp start"
$ns at 8.0 "$ftp stop"
$ns at 8.5 "finish"
$ns run
