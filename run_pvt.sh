#!/bin/bash
# PVT sweep for the ring VCO
echo "corner,temp,vdd,vctrl,freq_MHz,power_uW" > pvt.csv

for c in tt ss ff sf fs; do
  for t in -40 27 125; do
    for v in 1.62 1.8 1.98; do
      half=$(awk "BEGIN {print $v/2}")

      # make a copy of the testbench for this corner
      sed -e "/^\.lib/s/ tt\$/ $c/" \
          -e "s/^\.temp .*/.temp $t/" \
          -e "s/^Vdd vdd 0 .*/Vdd vdd 0 $v/" \
          -e "s/v(n2)=1.8/v(n2)=$v/" \
          -e "s/v(out)=0.9/v(out)=$half/g" \
          -e "s/\* 1\.8 \*/* $v */" \
          -e "s/^foreach vc .*/foreach vc 0.8 0.9 1.1 1.8/" \
          -e "s/vco\.csv/tmp.csv/g" \
          -e "/^plot/d" \
          -e "s/^\.endc/quit\n.endc/" \
          vco_tb.spice > tmp.spice

      rm -f tmp.csv
      ngspice -b tmp.spice > tmp.log 2>&1
      tail -n +2 tmp.csv | sed "s/^/$c,$t,$v,/" >> pvt.csv
      echo "done: $c $t C $v V"
    done
  done
done
