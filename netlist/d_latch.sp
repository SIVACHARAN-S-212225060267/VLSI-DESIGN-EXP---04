* Ex 04 - Positive-level CMOS D latch (transmission-gate type)
* CLK = 1 : transparent (Q follows D)   CLK = 0 : hold
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd  vdd 0 'supply'
vclk clk 0 pulse(0 'supply' 5n 100p 100p 10n 20n)
vd   d   0 pulse(0 'supply' 3n 100p 100p 13n 30n)

* clock inverter
mpc clkb clk vdd vdd pmos1 w=2u l=0.18u
mnc clkb clk 0   0   nmos1 w=1u l=0.18u

* input transmission gate (on when CLK = 1)
mnt1 d clk  x 0   nmos1 w=1u l=0.18u
mpt1 d clkb x vdd pmos1 w=2u l=0.18u

* storage inverters
mp1 qb x  vdd vdd pmos1 w=2u l=0.18u
mn1 qb x  0   0   nmos1 w=1u l=0.18u
mp2 q  qb vdd vdd pmos1 w=2u l=0.18u
mn2 q  qb 0   0   nmos1 w=1u l=0.18u

* feedback transmission gate (on when CLK = 0)
mnt2 q clkb x 0   nmos1 w=1u l=0.18u
mpt2 q clk  x vdd pmos1 w=2u l=0.18u
cl   q 0 10f

.tran 10p 80n
.probe v(clk) v(d) v(q) v(qb)
.end
