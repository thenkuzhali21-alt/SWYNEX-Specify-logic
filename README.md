# SWYNEX-Specify-logic
Simulated Digital Controller project 
# VLSI Internship – Task 1: Specify Logic

## Project Overview
This project implements and validates a basic digital controller logic specification using the supplied synthetic practice dataset.

## Objective
To understand the input conditions, derive the Boolean expression, prepare a truth table, and validate the expected output.

## Logic Specification
The Boolean expression is:

`Y = (~reset) & enable & input_a & input_b`

The output becomes HIGH only when reset is LOW and all three other inputs are HIGH.

## Project Files
- `practice-data.csv` – Original supplied input data.
- `data-dictionary.csv` – Description of input fields.
- `validation-template.csv` – Supplied validation template.
- `truth_table.csv` – Completed truth table.
- `validation_results.csv` – Validation test results.
- `logic_specification.v` – Verilog design.
- `logic_specification_tb.v` – Verilog testbench.
- `assumptions.md` – Design assumptions and limitations.
- `evidence/` – Simulation and validation screenshots.

## Validation
The project includes:
1. Normal input validation.
2. Missing-input validation.
3. Constraint-violation validation.

Expected and observed results are recorded in the validation results file.

## Tools Used
- Verilog HDL
- Verilog simulator
- CSV files
- GitHub

## Learning Outcome
Learned how to translate a Boolean expression into Verilog, construct a truth table, test input conditions, and document validation results.

## Notes
This is a simulated learning project using supplied practice data. The design is combinational and does not use a clock. Reset is treated as active HIGH.
