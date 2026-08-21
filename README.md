# Hydrodynamic flood workflows

This project records the linked MATLAB workflows used to prepare hydrodynamic model inputs and analyse surface and underground flood simulations.

## Project structure

- `preprocessing`: rainfall inputs, terrain and bathymetry construction, staircase configurations and street-inlet layouts.
- `postprocessing`: depth, velocity and discharge analysis, model-skill assessment and staircase hazard metrics.

The preprocessing routines generate inputs for the hydrodynamic solver. The resulting model outputs are then interpreted by the post-processing routines.

## Data and paths

Raw model outputs, external solvers and study datasets are excluded from the repository. Scripts use repository-relative `data` and `outputs` directories so local filesystem locations do not need to be embedded in source code.
