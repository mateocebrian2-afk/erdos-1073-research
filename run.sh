#!/bin/bash
# usage: run.sh X tag
X=$1; T=$2
s=$(date +%s)
./enumerate $X pairs_$T.txt > raw_$T.txt 2> run_$T.err
sort -n -k1,1 -k2,2 raw_$T.txt | awk '!seen[$1]++' > enum_$T.txt
e=$(date +%s); echo "wall_seconds=$((e-s)) terms=$(wc -l < enum_$T.txt)" >> run_$T.err
