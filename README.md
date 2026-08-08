# Hydrodynamic flood workflows

This project records the linked MATLAB workflows used to prepare hydrodynamic model inputs and analyse surface and underground flood simulations.

## Project structure

- `preprocessing`: rainfall inputs, terrain and bathymetry construction, staircase configurations and street-inlet layouts.
- `postprocessing`: depth, velocity and discharge analysis, model-skill assessment and staircase hazard metrics.

The preprocessing routines generate inputs for the hydrodynamic solver. The resulting model outputs are then interpreted by the post-processing routines. Raw model outputs, external solvers and study datasets are excluded.
