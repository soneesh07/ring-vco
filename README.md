# Current-Starved Ring VCO in SKY130

5-stage current-starved ring VCO with bias circuit and output buffer,
simulated in ngspice with the SKY130 PDK. Supply is 1.8 V.

## Results (pre-layout, TT, 27 C, 20 fF load)

| Quantity | Value |
|---|---|
| Tuning range (Vctrl 0.6 to 1.8 V) | 11 MHz to 2.13 GHz |
| Kvco (Vctrl 0.8 to 1.1 V) | 3.8 GHz/V |
| Power at 736 MHz (Vctrl 0.9 V) | 213 uW |

## PVT (45 runs)

Corners tt, ss, ff, sf, fs; -40, 27, 125 C; 1.62, 1.8, 1.98 V.

- Frequency at Vctrl 0.9 V: 414 MHz to 1.05 GHz
- Power at Vctrl 0.9 V: 102 to 383 uW
- Range reachable in every corner: 611 MHz to 1.09 GHz

## Files

- vco_tb.spice : circuit and tuning sweep
- run_pvt.sh : PVT sweep script
- vco.csv, pvt.csv : results

## How to run

Run inside the IIC-OSIC-TOOLS container
(the .lib path in vco_tb.spice points to /foss/pdks).

    ngspice vco_tb.spice
    bash run_pvt.sh
