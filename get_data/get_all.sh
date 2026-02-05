#!/bin/bash

eval "$(conda shell.bash hook)"
conda activate igm2

for p in params_*;
do
   tmp=${p#*_} 
   s=${tmp%.*}
   output_fname="input_saved_"$s".nc"

   if [ ! -f $output_fname ]; then
       igm_run --param_file $p
   fi
done
