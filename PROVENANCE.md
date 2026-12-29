# Provenance of the SSW simulation data

This repository contains the exact Isca code used to generate the simulation
data in the accompanying paper on learning sudden stratospheric warmings (SSWs)
from Isca simulations. It has two commits:

1. **Isca code snapshot.** Local commit `a31ca47baf5c79cb032a8b99e9029f26be2cb400`,
   imported unchanged. The internal `.git.backup` folder was left out because
   it is git metadata, not source code. The same snapshot was released earlier
   on the `paper-datageneration` branch of
   https://github.com/oskarbohnlassen/isca_emulator_datageneration.
2. **Settings and scripts used for this paper.** The edits that were in the
   working tree when the simulation ran, plus the two SLURM job scripts used
   on JASMIN LOTUS. Every run folder of the simulation records commit `a31ca47`
   and these edits in its `git_hash_used.txt`.

## Origin of the code

The snapshot was prepared from the Isca version of Mudhar et al. (2024), which
includes the Polvani–Kushner stratosphere, the sponge layer and the wave
heating used here:

- Mudhar remote: https://github.com/rgnmudhar/Isca_rmudhar
- Recorded `mudhar/master` commit: `7acc5d2c10bfa8f116d9e0f90d535a3067f898cd`
- Upstream Isca: https://github.com/ExeClim/Isca

The original Isca authors and contributors retain credit for Isca. Please cite
Vallis et al. (2018), "Isca, v1.0: a framework for the global modelling of the
atmospheres of Earth and other planets at varying levels of complexity",
Geoscientific Model Development, https://doi.org/10.5194/gmd-11-843-2018,
and Mudhar et al. (2024) for the configuration. Citation metadata for Isca is
in `CITATION.cff`.

## How the data were generated

1. `exp/test_cases/polvani_kushner/run_lotus.sh` runs
   `exp/test_cases/polvani_kushner/polvani_kushner_test_case.py`, which starts
   from rest and integrates the model in 30-day segments. The experiment is
   `Oskar_data_generation_very_large_q6m2y45l800u200_L60`. The data used in
   the paper are the first 420 segments (12,600 days).
2. `postprocessing/plevel_interpolation/scripts/run_plevel_lotus.sh` runs
   `run_plevel.py`, which interpolates the 3-hourly output from sigma levels
   to 60 pressure levels between 0.01 and 900 hPa
   (`run_plevel.py`, line 47).

## Where each value of the paper's Isca configuration table is set

| Table row | File | Line |
|---|---|---|
| T42, 60 levels | `exp/test_cases/polvani_kushner/polvani_kushner_test_case.py` | 6 |
| Uneven sigma levels | same | 81 |
| Time step 240 s | same | 64 |
| 360-day calendar | same | 66 |
| $T_0$ = 315 K | same | 94 |
| $T_\mathrm{strat}$ = 216.65 K | same | 95 |
| $\Delta T_y$ = 60 K | same | 96 |
| $\Delta\theta_z$ = 10 K | same | 97 |
| $\sigma_b$ = 0.7 | same | 98 |
| $1/k_a$, $1/k_s$, $1/k_f$ = 40, 4, 1 days | same | 101–103 |
| Polvani–Kushner profile and vortex on | same | 111–112 |
| $\varepsilon$ = 0 | same | 113 |
| $\gamma$ = 4 K/km | same | 114 |
| Vortex cooling starts at 13 km | same | 115 |
| Sponge layer on | same | 117 |
| Wave heating on, file `q6m2y45l800u200` | same | 28, 120–121 |
| Negative $k_a$, $k_s$, $k_f$ are in days | `src/atmos_param/hs_forcing/hs_forcing.F90` | 401–418 |
| Vortex edge 50°N and width 10° (defaults) | same | 112 |
| Sponge below 0.5 hPa, 0.5-day damping (defaults) | same | 117–118 |
| Vortex cooling from $T_\mathrm{strat}$ at rate $\gamma$ | same | 583, 707 |
| Heating: 6 K/day, $m$ = 2, 45°N, 800–200 hPa | `input/input_files.py` | 151 |
| Heating width 0.175 rad (10°) | same | 162 |
| Heating formula | same | 167–171 |
| Heating field used by the model | `input/asymmetry/q6m2y45l800u200.nc` | – |
