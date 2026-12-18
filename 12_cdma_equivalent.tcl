# Experiment 12: CDMA-equivalent multi-user shared-channel model
# Stock NS-2.35 does not contain a native CDMA MAC. This experiment uses
# multiple simultaneous users sharing the same bottleneck and assigns a
# different flow/code identifier to each user. For an actual CDMA PHY/MAC,
# use the Call-Net/appropriate CDMA extension supplied by the institution.
set ns [new Simulator]
set tr [open exp12.tr w]
set nm [open exp12.nam w]
$ns trace-all $tr
$ns namtrace-all $nm
# Shared channel / cell abstraction
set bs [$ns node]
set gw [$ns node]
$ns duplex-link $bs $gw 1Mb 20ms DropTail
$ns queue-limit $bs $gw 20
# Three users share the same channel.
for {set i 0} {$i < 3} {incr i} {
   set u($i) [$ns node]
   $ns duplex-link $u($i) $bs 256Kb 5ms DropTail
   $ns queue-limit $u($i) $bs 10
   set udp($i) [new Agent/UDP]
   set sink($i) [new Agent/Null]
   $ns attach-agent $u($i) $udp($i)
   $ns attach-agent $gw $sink($i)
   $ns connect $udp($i) $sink($i)
   # fid_ is used here as a simple code/user identifier.
   $udp($i) set fid_ [expr $i + 1]
   set cbr($i) [new Application/Traffic/CBR]
   $cbr($i) set packetSize_ 256
   $cbr($i) set interval_ 0.01
   $cbr($i) set random_ false
   $cbr($i) attach-agent $udp($i)
   $ns at [expr 0.5 + $i * 0.2] "[set cbr($i)] start"
   $ns at 8.5 "[set cbr($i)] stop"
}
proc finish {} {
   global ns tr nm
   $ns flush-trace
   close $tr
   close $nm
   exit 0
}
$ns at 9.0 "finish"
$ns run
