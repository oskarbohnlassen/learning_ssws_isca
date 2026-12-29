#!/bin/bash
#SBATCH --job-name=polvani-kushner
#SBATCH --export=NONE
#SBATCH --chdir=/gws/ssde/j25a/ai4er/users/obola/work/repositories/isca
#SBATCH --partition=special
#SBATCH --account=special
#SBATCH --qos=special
#SBATCH --nodes=1
#SBATCH --ntasks=36
#SBATCH --cpus-per-task=1
#SBATCH --mem=150G
#SBATCH --time=48:00:00
#SBATCH --output=polvani_kushner_%j.out
#SBATCH --error=polvani_kushner_%j.err

set -eo pipefail

source /gws/ssde/j25a/ai4er/users/obola/opt/miniconda3/etc/profile.d/conda.sh
conda activate isca_env

export LD_LIBRARY_PATH="$CONDA_PREFIX/lib:${LD_LIBRARY_PATH:-}"

export GFDL_BASE=/gws/ssde/j25a/ai4er/users/obola/work/repositories/isca
export GFDL_WORK=/gws/ssde/j25a/ai4er/users/obola/work/isca_work
export GFDL_DATA=/gws/ssde/j25a/ai4er/users/obola/work/data/isca_output_dir
export GFDL_ENV=ubuntu_conda

mkdir -p "$GFDL_WORK" "$GFDL_DATA"

cd "$GFDL_BASE"
python exp/test_cases/polvani_kushner/polvani_kushner_test_case.py