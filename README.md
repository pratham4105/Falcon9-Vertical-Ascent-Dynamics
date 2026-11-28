# Falcon 9 — Vertical Ascent Dynamics

## Project Overview

This project investigates the vertical ascent dynamics of a Falcon 9-inspired launch vehicle using analytical and numerical methods in MATLAB.

Three mathematical models were developed with progressively increasing physical complexity to evaluate the influence of variable vehicle mass, atmospheric drag, and altitude-dependent gravitational acceleration on rocket performance.

## Project Objectives

- Develop equations of motion for a vertically ascending rocket.
- Simulate rocket motion using MATLAB's ode45 solver.
- Compare analytical and numerical solutions.
- Investigate the effects of atmospheric drag and variable gravity.
- Analyze altitude, velocity, acceleration, and force histories.

## Mathematical Models

| Model | Variable Mass | Atmospheric Drag | Variable Gravity |
|-------|---------------|------------------|------------------|
| Model 1 | Yes | No | No |
| Model 2 | Yes | Yes | No |
| Model 3 | Yes | Yes | Yes |

### Model 1 — Ideal Vertical Ascent

Models the rocket using constant thrust, decreasing vehicle mass, and constant gravitational acceleration. Analytical solutions are compared with numerical results.

### Model 2 — Atmospheric Drag

Introduces aerodynamic drag and an exponential atmospheric density model to investigate the effects of atmospheric resistance during ascent.

### Model 3 — Altitude-Dependent Gravity

Expands the previous model by incorporating gravitational acceleration that varies with altitude.

## Simulation Parameters

| Parameter | Value |
|-----------|-------|
| Initial vehicle mass | 550,000 kg |
| Propellant mass flow rate | 2,500 kg/s |
| Thrust | 8 MN |
| Vehicle diameter | 3.7 m |
| Drag coefficient | 0.8 |
| Simulation duration | 160 s |

## Repository Structure

- `Falcon9Mod1.m` — Model 1 equations of motion
- `mod1_main.m` — Model 1 simulation
- `Falcon9Mod2.m` — Model 2 equations of motion
- `mod2_main.m` — Model 2 simulation
- `Falcon9Mod3.m` — Model 3 equations of motion
- `mod3_main.m` — Model 3 simulation

## How to Run

1. Download all MATLAB files from this repository.
2. Place them in the same MATLAB working directory.
3. Run `mod1_main.m`, `mod2_main.m`, or `mod3_main.m` depending on the model you wish to simulate.

## Engineering Skills Demonstrated

- Computational flight dynamics
- Differential equation modeling
- Numerical integration
- Analytical solution development
- Aerodynamic drag modeling
- MATLAB programming
- Engineering data visualization

## Academic Context

Developed as part of AE 2220: Dynamics at the Georgia Institute of Technology.

This project uses simplified engineering assumptions and is not an official SpaceX flight simulation.

## Author

Pratham Thakkar  
Aerospace Engineering  
Georgia Institute of Technology
