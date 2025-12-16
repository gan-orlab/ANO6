#!/bin/bash

module load nixpkgs/16.09
module load gcc/7.3 r/3.5.2

srun --mem=120G --cpus-per-task=10 --time=9:00:00 Rscript MetaSKAT_TMEM16F_RERUN.R 2>&1 | tee logs/METASKAT_TMEM16F.log


module load nixpkgs/16.09
module load gcc/7.3 r/3.5.2

srun --mem=120G --cpus-per-task=10 --time=9:00:00 Rscript MetaSKAT_TMEM16F_RERUN_G2019S.R 2>&1 | tee logs/METASKATg2019s_TMEM16F.log


module load nixpkgs/16.09
module load gcc/7.3 r/3.5.2

srun --mem=120G --cpus-per-task=10 --time=12:00:00 Rscript justmeta_tmem16f_g2019s.R 2>&1 | tee logs/justMETASKATg2019s_TMEM16F.log
