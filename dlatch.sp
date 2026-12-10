* Ex 04 - D Latch (transparent when CLK = 1) using transmission gates + inverters
.include models.inc
.param VDD=1.8 Wn=0.9u Wp=2.7u L=0.18u
Vdd vdd 0 DC {VDD}
Vclk clk 0 PULSE({VDD} 0 10n 0.1n 0.1n 9.9n 20n)
Vd d 0 PWL(0 0 3n 0 3.1n {VDD} 6n {VDD} 6.1n 0 12n 0 12.1n {VDD} 24n {VDD} 24.1n 0 26n 0 26.1n {VDD} 36n {VDD} 36.1n 0 44n 0 44.1n {VDD} 52n {VDD} 52.1n 0 72n 0 72.1n {VDD} 80n {VDD})
* clock inverter
Mpc clkb clk vdd vdd PMOS180 W={Wp} L={L}
Mnc clkb clk 0   0   NMOS180 W={Wn} L={L}
* input TG : ON when CLK=1
Mn1 x clk d 0   NMOS180 W={Wn} L={L}
Mp1 x clkb d vdd PMOS180 W={Wp} L={L}
* forward inverters  x -> nq -> q
Mp2 nq x vdd vdd PMOS180 W={Wp} L={L}
Mn2 nq x 0   0   NMOS180 W={Wn} L={L}
Mp3 q nq vdd vdd PMOS180 W={Wp} L={L}
Mn3 q nq 0   0   NMOS180 W={Wn} L={L}
* feedback TG : ON when CLK=0 (holds the value)
Mn4 x clkb q 0   NMOS180 W={Wn} L={L}
Mp4 x clk  q vdd PMOS180 W={Wp} L={L}
Cx x 0 5f
Cq q 0 20f
.control
 set wr_singlescale
 tran 0.01n 80n
 wrdata tran.dat v(clk) v(d) v(q)
 quit
.endc
.end
