#ACCEL PCB V15.00.50 Auto-Generated DO File
# Mon May 28 15:00:20 2001
#
bestsave on $\best.w
status_file $\progress.sts
#
unit mil
#
grid wire 25.000000 
grid via 25.000000 
#
rule pcb (width 12.0)
#
bus diagonal
route 50
clean 4
route 50 16
clean 4
filter 5
route 100 16
clean 2
delete conflicts
#
write wire $\AMS4-2ISS4.w
spread 
miter
write wire $\AMS4-2ISS4.m
#
write session $\AMS4-2ISS4.ses
report status $\AMS4-2ISS4.sts
