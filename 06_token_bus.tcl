# Experiment 6: Token Bus (logical token-passing emulation)
# Five stations share a bus. Only the station holding the logical token
# transmits during its assigned time slot.
set ns [new Simulator]
set tr [open exp6.tr w]
set nm [open exp6.nam w]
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
set lan [$ns newLan "$n(0) $n(1) $n(2) $n(3) $n(4)" 10Mb 2ms LL Queue/DropTail MAC/Csma/Cd Channel]
# Token order: 0 -> 1 -> 2 -> 3 -> 4.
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
   set t [expr 0.5 + $i * 1.0]
   $ns at $t "[set ftp($i)] start"
   $ns at [expr $t + 0.7] "[set ftp($i)] stop"
}
$ns at 7.0 "finish"
$ns run
