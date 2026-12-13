# PMSM Fault Diagnosis Using MATLAB/Simulink and KNN

## Project Overview
This project presents a simulation-based fault diagnosis system for a Permanent Magnet Synchronous Motor (PMSM). MATLAB/Simulink is used to simulate healthy and faulty operating conditions. Statistical features are extracted from electrical and mechanical signals and used to classify fault conditions using the K-Nearest Neighbors (KNN) algorithm.

## Fault Classes
The project considers 11 operating conditions:
- Healthy
- Single-phase faults: AG, BG, CG
- Phase-to-phase faults: AB, BC, CA
- Double-phase-to-ground faults: ABG, BCG, CAG
- Three-phase fault: ABC

## Methodology
1. Develop and run PMSM models in MATLAB/Simulink.
2. Generate simulation data for all 11 conditions.
3. Extract statistical features from current, voltage, rotor speed, and electromagnetic torque.
4. Construct a labelled feature dataset.
5. Use KNN for fault classification.

## Feature Extraction
Seven statistical features are extracted from each of eight signal channels:
- RMS
- Mean
- Standard deviation
- Peak magnitude
- Peak-to-peak
- Kurtosis
- Skewness

This produces 56 input features and one fault-class label.

## Dataset
- Total samples: 110
- Fault classes: 11
- Samples per class: 10
- Total columns: 57

## Repository Structure
- `01_Simulink_Model/` – PMSM simulation models
- `02_MATLAB_Code/` – MATLAB scripts
- `03_Dataset/` – Extracted feature datasets
- `04_Results/` – Classification results and plots
- `05_Trained_Model/` – Trained KNN model

## Tools and Technologies
- MATLAB
- Simulink
- Statistical Feature Extraction
- K-Nearest Neighbors (KNN)
- GitHub

## Project Scope and Limitations
This is a simulation-based study. Physical hardware validation has not been performed. The reported classification performance must be evaluated using independent simulation runs to avoid overly optimistic results from correlated data windows.

## Author
Adithya M
