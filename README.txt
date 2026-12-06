EC4010 DIGITAL SYSTEM DESIGN
FPGA CALCULATOR PROJECT

PROJECT TITLE:
8-Bit FPGA Calculator using DE10-Lite

SOFTWARE REQUIRED:
1. Intel Quartus Prime
2. ModelSim/Questa Intel FPGA Edition (for simulation)
3. DE10-Lite FPGA Board

HARDWARE:
DE10-Lite FPGA Development Board

HOW TO OPEN THE PROJECT:

1. Open Intel Quartus Prime.
2. Select File -> Open Project.
3. Open the file:
   EC4010_Calculator.qpf
4. Check that all Verilog source files are included.
5. Compile the project using:
   Processing -> Start Compilation.

HOW TO RUN ON DE10-LITE:

1. Connect the DE10-Lite board to the computer.
2. Connect the USB-Blaster.
3. Compile the project.
4. Open Tools -> Programmer.
5. Select USB-Blaster.
6. Select the generated .sof file.
7. Click Start.
8. After programming, operate the calculator using the
   switches and push buttons on the DE10-Lite board.

SIMULATION:

1. Open ModelSim/Questa.
2. Create/open the simulation project.
3. Add the required Verilog source files.
4. Add the required testbench files.
5. Compile all files.
6. Start the simulation.
7. Add the required input and output signals to the waveform.
8. Run the simulation and observe the results.

PROJECT FUNCTIONS:

1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Seven-segment display
