#!/bin/bash

cd 1_velocity_only
echo "1_velocity_only"
for experimentdir in */;
do
    cd $experimentdir
    echo $experimentdir
    for invertdir in *invert*/;
    do 
        cd "$invertdir"
        bash clean.sh
        rm -r iceflow-model
        rm clean.sh
        cd ..
    done
    cd ..
done
cd ..

cd 2_velocity_and_thk
echo "2_velocity_and_thk"
for experimentdir in */;
do
    cd $experimentdir
    echo $experimentdir
    for invertdir in *invert*/;
    do 
        cd "$invertdir"
        bash clean.sh
        rm -r iceflow-model
        rm clean.sh
        cd ..
    done
    cd ..
done
cd ..


cd 3_arrhenius_sensitivity
echo "3_arrhenius_sensitivity"
for invertdir in *invert*/;
do 
    cd "$invertdir"
    bash clean.sh
    rm -r iceflow-model
    rm clean.sh
    cd ..
done
cd ..

cd final_run_with_best_params
bash clean.sh
rm -r iceflow-model
rm clean.sh
cd ..


