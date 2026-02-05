#!/bin/bash

eval "$(conda shell.bash hook)"
conda activate igm2

# cd get_data
# for p in params_*;
# do
#    tmp=${p#*_} 
#    s=${tmp%.*}
#    output_fname="input_saved_"$s".nc"

#    if [ ! -f $output_fname ]; then
#        igm_run --param_file $p
#    fi
# done
# cd ..

cd 1_velocity_only
echo "1_velocity_only"
for experimentdir in */;
do
    cd $experimentdir
    echo $experimentdir
    for invertdir in *invert*/;
    do 
        cd "$invertdir"
        if [ ! -f convergence.png ]; then
            echo $invertdir
            bash clean.sh
            igm_run
        fi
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
        if [ ! -f convergence.png ]; then
            echo $invertdir
            bash clean.sh
            igm_run
        fi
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
    if [ ! -f convergence.png ]; then
        echo $invertdir
        bash clean.sh
        igm_run
    fi
    cd ..
done
cd ..

cd final_run_with_best_params
echo "final_run_with_best_params"
if [ ! -f convergence.png ]; then
    echo $invertdir
    bash clean.sh
    igm_run
fi
cd ..


