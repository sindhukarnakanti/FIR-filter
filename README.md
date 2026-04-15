<img width="612" height="112" alt="WhatsApp Image 2026-04-16 at 12 27 53 AM" src="https://github.com/user-attachments/assets/f99e3ee4-338b-4bf1-b8c4-8d133712d969" /># FIR-FILTER

*COMPANY*: CODTECH IT SOLUTIONS

*NAME*: KARNAKANTI SINDHU

*INTER ID*: CTIS7239

*DOMAIN*: VLSI

*DURATION*: 4 WEEKS

*MENTOR*: NEELA SANTHOSH KUMAR  

# Digital FIR Filter Design 

This project focuses on the design and simulation of a Digital FIR (Finite Impulse Response) Filter using Verilog and MATLAB. The filter processes input signals to produce a smooth output by reducing noise and unwanted frequency components.

# FIR Filter
A Finite Impulse Response (FIR) filter is a digital filter whose output depends only on the current and past input values. It does not use feedback, making it always stable.
Key Features:
- No feedback (non-recursive)
- Always stable
- Linear phase response
- Easy to implement in hardware (VLSI)
# FIR Filter Operation
The FIR filter works using Multiply and Accumulate (MAC) operations:
1. Store input samples using delay elements
2. Multiply each sample with coefficients
3. Add all results to produce output 

# FIR-formula

<img width="612" height="112" alt="WhatsApp Image 2026-04-16 at 12 27 53 AM" src="https://github.com/user-attachments/assets/f99e3ee4-338b-4bf1-b8c4-8d133712d969"


# Verilog Implementation

# FIR Filter Design Code Explanation
- Shift Registers ("x0, x1, x2, x3")
  Store current and past inputs
- Coefficients ("h0, h1, h2, h3")
  Define filter behavior
- MAC Operation
  Multiply inputs with coefficients and sum
- Clock ("clk")
  Synchronizes operations
- Reset ("rst")
  Initializes values
  
 On every clock cycle:
- Input is shifted
- Multiplication happens
- Output is updated

# Verilog Testbench Explanation
The testbench is used to simulate and verify the design.
 Key Components:
- Clock Generation
  Creates periodic signal using "always #5 clk = ~clk;"
- Input Stimulus ("x_in")
  Applies test values (1,2,3,...)
- Reset Control
  Initializes filter
- Monitoring ("$monitor")
  Displays input and output values
- Waveform Dump ("$dumpfile", "$dumpvars")
  Generates ".vcd" file for waveform viewing
# Verilog Waveform Analysis
- Output is delayed due to stored past values
- Output is smoother than input (low-pass behavior)
- Initial outputs are small due to empty registers
Example:
Input| Output
1| 1
2| 4
3| 9
4| 16

# verilog output

<img width="2418" height="1362" alt="Image" src="https://github.com/user-attachments/assets/2c77da92-eb75-4919-b374-acf7691b1786" />
# MATLAB Implementation

# Code Explanation
- Input Signal ("x")
  Sequence or sinusoidal signal
- Filter Coefficients ("h" or "b")
  Designed manually or using "fir1()"
- Filtering Operation
  Using "filter(b,1,x)"
- Visualization
  Using "plot", "stem", and "freqz"
  
# MATLAB Waveform Analysis
- Input signal may contain noise
- Output signal becomes smooth
- High-frequency components are removed

# Frequency Response:
- Passband → low frequencies
- Stopband → high frequencies

# Performance Analysis
* Stability*

FIR filters are always stable (no feedback)

*Linear Phase*

No distortion in signal shape

* Complexity*

Depends on number of taps (multipliers required)

 *Delay*

Output depends on past inputs → introduces delay


# Tools Used

- Xilinx vivado
- MATLAB

