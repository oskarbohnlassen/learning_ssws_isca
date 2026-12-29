#!/bin/bash
# Convert the completed daily Isca output to pressure levels on LOTUS.
# This is a serial postprocessing task: plev.x is invoked once per run file.
#SBATCH --job-name=isca-plevel
#SBATCH --export=NONE
#SBATCH --chdir=/gws/ssde/j25a/ai4er/users/obola/work/repositories/isca
#SBATCH --partition=special
#SBATCH --account=special
#SBATCH --qos=special
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=32G
#SBATCH --time=16:00:00
#SBATCH --output=plevel_%j.out
#SBATCH --error=plevel_%j.err

set -eo pipefail

source /gws/ssde/j25a/ai4er/users/obola/opt/miniconda3/etc/profile.d/conda.sh
conda activate isca_env

export LD_LIBRARY_PATH="$CONDA_PREFIX/lib:${LD_LIBRARY_PATH:-}"
export GFDL_BASE=/gws/ssde/j25a/ai4er/users/obola/work/repositories/isca
export GFDL_WORK=/gws/ssde/j25a/ai4er/users/obola/work/isca_work
export GFDL_DATA=/gws/ssde/j25a/ai4er/users/obola/work/data/isca_output_dir
export GFDL_ENV=ubuntu_conda

# plevel_fn.py calls ./plevel.sh, so this working directory is intentional.
cd "$GFDL_BASE/postprocessing/plevel_interpolation/scripts"
python run_plevel.py
