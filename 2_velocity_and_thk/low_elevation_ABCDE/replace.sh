#!/bin/bash

for invertdir in *invert*/;
do 
    cd "$invertdir"
    sed -i 's/BDEGLN/ABCDE/g' params.json
    cd ..
done