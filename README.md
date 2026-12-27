# Task 3 – Simulate Testbench

## VLSI Design Internship – Swynex Technologies

### Objective
To design and simulate a Verilog testbench for a digital controller and verify its functionality by comparing expected and observed outputs.

### Tools Used
- AMD Vivado
- Verilog HDL
- Vivado Simulator
- Microsoft Excel
- GitHub

### Files Included
- `controller.v` – Verilog controller design.
- `controller_tb.v` – Testbench used for simulation.
- `practice-data.csv` – Original synthetic input data.
- `data-dictionary.csv` – Description of input fields.
- `validation-results.csv` – Expected and observed validation results.
- `simulation_waveform.png` – Simulation evidence.

### Controller Logic

The controller uses the following Boolean expression:

```verilog
assign result = ~reset & enable & input_a & input_b;
```

The output becomes HIGH only when reset is LOW, enable is HIGH, and both input signals are HIGH.

### Procedure
1. Created the digital controller using Verilog.
2. Developed a testbench to apply different input combinations.
3. Simulated the design using AMD Vivado.
4. Observed the input and output signals in the waveform.
5. Compared expected outputs with simulated outputs.
6. Documented the validation results and saved simulation evidence.

### Validation

| Test ID | Test Case |
|---|---|
| T01 | Normal input |
| T02 | Missing or unknown input |
| T03 | Constraint violation |

The detailed expected results, observed results and pass/fail status are available in the validation CSV file.

### How to Run
1. Open AMD Vivado.
2. Add `controller.v` as a design source.
3. Add `controller_tb.v` as a simulation source.
4. Select Run Simulation → Run Behavioral Simulation.
5. Observe the waveform and Tcl Console output.

### Assumptions
- All normal inputs are single-bit binary values.
- Reset is active HIGH.
- The controller operates using combinational logic.
- Unknown inputs are represented using Verilog `x`.
- The supplied practice data is synthetic.

### Limitations
- The design is a reconstructed baseline based on the supplied expected outputs.
- Verification is limited to the implemented testbench cases.
- Physical implementation and timing analysis are outside the scope of this task.

### Conclusion
A Verilog testbench was developed to verify the digital controller. The simulation waveform and validation results provide evidence of the controller's behavior under different input conditions.
