# Experiment 5: Token Ring access emulation over a Star topology
# One central switch node connects all stations. Token ownership is
# represented by non-overlapping transmission slots.
set ns [new Simulator]
set tr [open exp5.tr w]
set nm [open exp5.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
set sw [$ns node]
for {set i 0} {$i < 5} {incr i} {
   set n($i) [$ns node]
   $ns duplex-link $sw $n($i) 10Mb 2ms DropTail
   $ns queue-limit $sw $n($i) 10
}
# Token sequence: station 0,1,2,3,4.
set dest {2 3 4 0 1}
for {set i 0} {$i < 5} {incr i} {
   set tcp($i) [new Agent/TCP/Reno]
   set sink($i) [new Agent/TCPSink]
   $ns attach-agent $n($i) $tcp($i)
   $ns attach-agent $n([lindex $dest $i]) $sink($i)
   $ns connect $tcp($i) $sink($i)
   $tcp($i) set fid_ [expr $i + 1]
   set ftp($i) [new Application/FTP]
   $ftp($i) attach-agent $tcp($i)
   set t [expr 0.5 + $i * 1.2]
   $ns at $t "[set ftp($i)] start"
   $ns at [expr $t + 0.8] "[set ftp($i)] stop"
}
$ns at 8.0 "finish"
$ns run
