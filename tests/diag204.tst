*Testcase DIAG X'204' subcode 7, number of CPU entries

# The real CPU count must match the number of CPU entries that are
# stored, since a guest walks that many entries. (Only fails on hosts
# with more than one logical CPU.)

numcpu 1
sysclear
archlvl z/Arch

r 1a0=00000001800000000000000000000200 # z/Arch restart PSW
r 1d0=0002000180000000000000000000DEAD # z/Arch pgm new PSW
r 300=00020001800000000000000000000000 # end of test PSW

r 200=58100700     # L    R1,X'700'    data area
r 204=58200704     # L    R2,X'704'    subcode
r 208=83120204     # DIAG R1,R2,X'204'
r 20c=50200800     # ST   R2,X'800'    return code
r 210=B2B20300     # LPSWE X'300'
r 700=0000200000010007

runtest .1

*Compare
r 800.4
*Want "Return code" 00000000
*Compare
r 2041.2
*Want "Virtual and real CPUs" 0101

*Done
