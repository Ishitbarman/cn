# Experiment 11: GSM-style cellular-link performance model
# Stock NS-2.35 equivalent model: low-rate cellular links + RED + delay.
# This is NOT a full GSM air-interface/MAC implementation.
set ns [new Simulator]
set tr [open exp11.tr w]
set nm [open exp11.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
set buf 10
set src [$ns node]
set ms [$ns node]
set bs1 [$ns node]
set bs2 [$ns node]
set dst [$ns node]
# Access/core links
$ns duplex-link $src $bs1 3Mb 10ms DropTail
$ns duplex-link $bs1 $ms 9.6Kb 500ms RED
$ns duplex-link $ms $bs2 9.6Kb 500ms RED
$ns duplex-link $bs2 $dst 3Mb 50ms DropTail
$ns queue-limit $bs1 $ms $buf
$ns queue-limit $ms $bs1 $buf
$ns queue-limit $bs2 $ms $buf
$ns queue-limit $ms $bs2 $buf
Queue/RED set thresh_ 5
Queue/RED set maxthresh_ 10
Queue/RED set adaptive_ 1
# TCP traffic through the GSM-style bottleneck.
set tcp [new Agent/TCP/Reno]
set sink [new Agent/TCPSink]
$ns attach-agent $src $tcp
$ns attach-agent $dst $sink
$ns connect $tcp $sink
$tcp set window_ 30
$tcp set packetSize_ 512
$tcp set fid_ 1
set ftp [new Application/FTP]
$ftp attach-agent $tcp
$ns at 1.0 "$ftp start"
$ns at 90.0 "$ftp stop"
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
$ns at 100.0 "finish"
$ns run
