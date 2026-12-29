# SLA and SLAK with shift counts of 31 to 63: all numeric bits are
# shifted out and the result is just the sign. Beyond 31, the zeros
# supplied on the right are shifted out as well, which is an overflow
# if the operand is negative.

*Testcase SLA/SLAK 1 by 31

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21001F00DD # SLAK R2,R1,31
r 20a=B2220040     # IPM  R4
r 20e=8B10001F     # SLA  R1,31
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=00000001

runtest .1

*Compare
r 800.8
*Want "Results" 00000000 00000000
*Compare
r 810.8
*Want "Condition codes" 30000000 30000000

*Done

*Testcase SLA/SLAK 1 by 32

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21002000DD # SLAK R2,R1,32
r 20a=B2220040     # IPM  R4
r 20e=8B100020     # SLA  R1,32
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=00000001

runtest .1

*Compare
r 800.8
*Want "Results" 00000000 00000000
*Compare
r 810.8
*Want "Condition codes" 30000000 30000000

*Done

*Testcase SLA/SLAK 0 by 63

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21003F00DD # SLAK R2,R1,63
r 20a=B2220040     # IPM  R4
r 20e=8B10003F     # SLA  R1,63
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=00000000

runtest .1

*Compare
r 800.8
*Want "Results" 00000000 00000000
*Compare
r 810.8
*Want "Condition codes" 00000000 00000000

*Done

*Testcase SLA/SLAK X'80000001' by 40

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21002800DD # SLAK R2,R1,40
r 20a=B2220040     # IPM  R4
r 20e=8B100028     # SLA  R1,40
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=80000001

runtest .1

*Compare
r 800.8
*Want "Results" 80000000 80000000
*Compare
r 810.8
*Want "Condition codes" 30000000 30000000

*Done

*Testcase SLA/SLAK -1 by 31

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21001F00DD # SLAK R2,R1,31
r 20a=B2220040     # IPM  R4
r 20e=8B10001F     # SLA  R1,31
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=FFFFFFFF

runtest .1

*Compare
r 800.8
*Want "Results" 80000000 80000000
*Compare
r 810.8
*Want "Condition codes" 10000000 10000000

*Done

*Testcase SLA/SLAK -1 by 32

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21002000DD # SLAK R2,R1,32
r 20a=B2220040     # IPM  R4
r 20e=8B100020     # SLA  R1,32
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=FFFFFFFF

runtest .1

*Compare
r 800.8
*Want "Results" 80000000 80000000
*Compare
r 810.8
*Want "Condition codes" 30000000 30000000

*Done

*Testcase SLA/SLAK -1 by 63

sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'
r 204=EB21003F00DD # SLAK R2,R1,63
r 20a=B2220040     # IPM  R4
r 20e=8B10003F     # SLA  R1,63
r 212=B2220050     # IPM  R5
r 216=90120800     # STM  R1,R2,X'800'
r 21a=90450810     # STM  R4,R5,X'810'
r 21e=B2B20300     # LPSWE X'300'
r 700=FFFFFFFF

runtest .1

*Compare
r 800.8
*Want "Results" 80000000 80000000
*Compare
r 810.8
*Want "Condition codes" 30000000 30000000

*Done
