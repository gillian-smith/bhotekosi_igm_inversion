#!/bin/bash

for invertdir in *invert*/;
do 
    cd "$invertdir"
    sed -i 's/BDEGLN/KLMNOPQ/g' params.json
    cd ..
done