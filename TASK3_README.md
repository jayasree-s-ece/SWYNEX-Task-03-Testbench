##### SWYNEX Technologies – VLSI Design Internship

##### Task 03: Simulate Testbench

###### Introduction:

For this task, I used Verilog HDL and Modelsim to simulate a simple digital controller. I applied the input combinations from the supplied practice dataset and compared the controller's output with the expected result. The practice data is synthetic and is used only for learning.

Controller behaviour

The design has four inputs: 'reset', 'enable', 'input\_a' and 'input\_b', and one output: 'Y'.



The Boolean expression is:

Y = (\~reset) \& enable \& input\_a \& input\_b



In simple terms, the output becomes HIGH only when reset is LOW and enable, input\_a and input\_b are all HIGH. An active-high reset forces the output LOW.



###### Files included:

verilog/controller.v' – controller design.

'verilog/controller\_tb.v' – testbench used for simulation.

'practice-data.csv' – supplied practice input data.

'data-dictionary.csv' – descriptions of the input fields.

'validation-template.csv' – supplied validation template.

'validation-results.csv' – summary of the completed validation checks.

'validation' – ModelSim transcript and waveform screenshots.



###### Tools used:

Verilog HDL

ModelSim

Notepad / text editor

Spreadsheet software for validation records



###### Simulation procedure:

I compiled the controller and testbench in ModelSim, loaded the testbench and ran the simulation to completion. The testbench applied all 16 combinations of the four one-bit inputs. It compared the observed output with the expected value and printed PASS or FAIL in the Transcript window.



Typical ModelSim commands:

tcl

vlib work

vlog verilog/controller.v

vlog verilog/controller\_tb.v

vsim work.controller\_tb

run -all



Run these commands from the project root folder. If the files are already open in a different working directory, adjust the paths accordingly.



###### Validation performed:

T01 – Normal input validation

All 16 combinations of reset, enable, input\_a and input\_b were simulated. The ModelSim Transcript screenshots show that the observed output matched the expected output for all 16 combinations.

Result: PASS



T02 – Unknown/missing input validation

The testbench assigns 'X' to 'input\_a' while the other inputs are set to values that allow the input to affect the output. The observed output is 'X', matching the expected simulation result.

Result: PASS



This is an unknown-value simulation check. It does not mean that an empty CSV cell was directly imported into ModelSim.



T03 – Reset-priority constraint validation

The testbench sets reset to HIGH while enable, input\_a and input\_b are HIGH. The observed output remains LOW, as required by the reset condition.

Result: PASS



###### Results and evidence:

The supplied screenshots show the 16 normal test cases, the unknown-input check, the reset-priority check and the waveform. The validation summary is recorded in 'validation-results.csv'.

Assumptions and limitations

The controller behaviour follows the Boolean expression and truth table used in the preceding task.

Reset is active-high.

Normal input signals are one-bit binary values.



'X' is a simulator unknown value; it is not a physical logic level or a literal blank CSV value.

The testbench applies the practice cases as Verilog stimulus; it does not automatically parse the CSV file.

The screenshots are the evidence for the reported ModelSim results.



###### Conclusion:

This task gave me practice in writing and running a Verilog testbench, checking different input combinations and comparing expected and observed outputs. It also helped me understand how ModelSim Transcript messages and waveforms can be used as verification evidence.

