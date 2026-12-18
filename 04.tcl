# Experiment 4: Token Ring (logical token-passing emulation)
# NS-2 does not provide a native IEEE 802.5 Token Ring MAC in the standard
# distribution. The script models token ownership by scheduling one sender
# at a time around a physical ring.
set ns [new Simulator]
set tr [open exp4.tr w]
set nm [open exp4.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
for {set i 0} {$i < 5} {incr i} {
   set n($i) [$ns node]
}
for {set i 0} {$i < 5} {incr i} {
   set j [expr ($i + 1) %5]
   $ns duplex-link $n($i) $n($j) 4Mb 5ms DropTail
   $ns queue-limit $n($i) $n($j) 10
}
# Each node gets a TCP/FTP flow only during its token slot.
set pairs {0 2 1 3 2 4 3 0 4 1}
set k 0
foreach {s d} $pairs {
   set tcp($k) [new Agent/TCP/Reno]
   set sink($k) [new Agent/TCPSink]
   $ns attach-agent $n($s) $tcp($k)
   $ns attach-agent $n($d) $sink($k)
   $ns connect $tcp($k) $sink($k)
   $tcp($k) set fid_ [expr $k + 1]
   set ftp($k) [new Application/FTP]
   $ftp($k) attach-agent $tcp($k)
   set t [expr 1.0 + $k * 1.5]
   $ns at $t "[set ftp($k)] start"
   $ns at [expr $t + 1.0] "[set ftp($k)] stop"
   incr k
}
$ns at 9.0 "finish"
$ns run
