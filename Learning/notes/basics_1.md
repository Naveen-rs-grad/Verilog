# Verilog

## Introduction

Verilog is a HDL (Hardware descritpion language) used to model digital systems by its functionality

why verilog important in hardware design?
- describe the functionality and structre of digital circuits
- simulation and verification before implementation
- synthesis for hardware implementation : process of converting yhigh level design description into a gate level representations that cam be implemented on hardware like FPGA or ASIC

<p align="center">
  <img src="images/1.png" alt="1">
</p>

module - basic building block eg: and_gate is the module name which has IO which are called ports
Include directives - to include sub modules
given example has 2 inpout ports and one output port

The given examples gives an AND gate

## Data types and operators

<p align="center">
  <img src="images/2.png" alt="2">
</p>

The input variables are generally a reg type

Here example is the name of the mdoule
internal registers and wire defined for connection purpose
assign - continous assignment, wire = wire 

always - procedural assignment , always @ (sensitivity list) { ... }

always will be sensituve to change the list

<p align="center">
  <img src="images/3.png" alt="3">
</p>

A[3:0] -> A[3], A[2], A[1], A[0] - > 4 bit number

[MSB:LSB]

{cout, sum} concatenation operation

<p align="center">
  <img src="images/4.png" alt="4">
</p>

continous assignment -> a = b & c, here a can be wire and right side can be registers. these must eb present outside procedural blocks like above always, intial

## Modelling styles in verilog

<p align="center">
  <img src="images/5.png" alt="5">
</p>

There are three styles of modeling in verilog
- Gate level (lowest level)
- Data flow 
- Behavioral level (highest level)

Here in this example , we will be designing a 2 x 1 MUX

<p align="center">
  <img src="images/6.png" alt="6">
</p>

A two cross one multiplexer is being implemented by this following circuit diagram, which we will be converting into a binary log code, as shown above in modelling image.

Gate level:

So we follow the convention that we will be using the output parameter first and followed by the input. For example, if you check the not gate operation, here the not not cell is the internal wire used, which is the output and cell is the input here, and similarly for and nor gate.

Here, the and, not, or are the Verilog built-in primitive gates.

Data flow level:

Y can be represented as : Y = A.S' + B.S

Behavioural level:

using procedural assignment

In verilog the input params are wires and output params are reg in the parameter list atatched to the module name

always @ (*) -> all the input variables will be added to the sensitive list

<p align="center">
  <img src="images/7.png" alt="7">
</p>

So here we are implementing a eight cross one mux. For that we will be needing three select lines and eight inputs and one output. So here we are using behavioral description and we are using a case statement here. So we can identify the behavior by using the procedural statement always and the star represents for any change in d or select. The procedural block is being executed and the value of Y is being assigned and if the default value of Y is zero.

<p align="center">
  <img src="images/8.png" alt="8">
</p>

So the next example we will be seeing is the priority encoder. We have a eight inputs and one valid output and valid signal. So the eight inputs are ordered by the priority based on the MSB bit set. For example, if the seventh bit is set, this output is the seventh input. And similarly, if the sixth bit is set, the output is six. So, for example, in order for the output to be fifth signal, then the seventh and sixth input should not be set. And that's how we achieve the priority encoding (using if, else if ...) in this behavioral level implementation. 

Differenet case statements :

- case
- casex
- casez

## Sequential circuits

<p align="center">
  <img src="images/9.png" alt="9">
</p>

Here in the sequential circuit example, first we have a D flip flop implementation followed by a, S flip, SR flip flop. Now, flip flop is a one bit device which holds the information of one bit. And first we will consider the example of D flip flop. Now, for every positive edge of the clock, the value of Q is determined based on the input D. Now, when the reset is zero, irrespective of the input D, the Q value is always zero. And when the reset is one, if the D is one, the Q value is one; otherwise, zero. So here we are using '<=' operator, which is a non-blocking assignment operator, which we will be discussing further. Followed by SR flip flop. So here, the trick is we are concatenating S and R. So here, S and R are considered to be two bits concatenated. So for that, we have four cases. So accordingly, the Q value is set. So if we consider the first case, here the S and R are both zero. And if we consider the second case, the R is equal to one and S is equal to zero. Likewise, based on the truth table of the S-R flip-flop, we are assigning this Q, a behavioral description for this S-R flip-flop.


<p align="center">
  <img src="images/10.png" alt="10">
</p>

So in the above example, we are implementing a T and JK flip flop. So, so for T flip flop, based on the value of T, whether the Q output value is toggled or it is hold, and it happens for every positive edge clock. And in case of JK flip flop, the only difference between SR flip flop is that for JK value to be three, the output is toggled, and in case of a SR flip flop, it was high impedance state, and here also we are using the concatenation operator .

<p align="center">
  <img src="images/11.png" alt="11">
</p>

So in the above picture, we will we are discussing about the synchronous reset and asynchronous reset. In case of synchronous reset, the reset happens with the positive edge of the clock. In this example, basically, the reset is dependent on the clock. And if you see the procedural statements, we have when the positive edge of the clock is triggered. We begin the procedural statement and then we check for if reset is asserted or not. Then the value of Q is set to zero. And similarly, in case of async asynchronous reset, here the reset happens irrespective of the clock. So the always statement has is triggered based on the positive edge of the clock or the positive edge of the reset signal. and their depiction signal depiction is given below in the picture.

Blocking vs Non-blocking assignments:

<p align="center">
  <img src="images/12.png" alt="12">
</p>

So the blocking assignment and the non non-blocking assignment, the difference comes with respect to the execution of the statements. Let's say we have statement one, two, three. So, in case of blocking assignment, the statement one is executed, followed by statement two, and statement three. And in case of non-blocking assignment, the statements are executed parallelly.

<p align="center">
  <img src="images/13.png" alt="13">
</p>

So here we take the example of swapping, and in case of a blocking statement, if carefully observe, first statement temp equal to b is executed, followed by b equal to a, and followed by a equal to temp variable. This is a standard swapping instruction, which we do see also. And in case of non-blocking assignment, a and b are executed parallelly. So a will have the value of b, and b will have the value of a, even before a being updated, and b being updated.

## Instation of sub modules

<p align="center">
  <img src="images/14.png" alt="14">
</p>

So we will be seeing the instantiation of submodules, with the help of a full adder. Full adder can be made with the use of two half adders and one OR gate. So, here we have the sub module called half adder, and it performs the action. Here we can see some one carry one carry two are internal signals. So those are the are considered to be wire. So that's why we are initializing. Some one carry one carry two to be wires, and if you can see the half adder, we are assigning first half adder half adder as H zero, and its output is some one, and their its input and carry one, and its input is A and B, and similarly for H H one the next half adder, thus output is sum which is presenting this module as output, and carry two, which is a wire, and sum1, cin, and likewise for the OR gate.

##  Testbench

Very cruical in verilog

<p align="center">
  <img src="images/15.png" alt="15">
</p>

So let's take an example of and operation in the and how it's used in timestamping and baillog. So the first statement time scale mentions one nanosecond per one picosecond. So the for example, what it says is for every timestamp used in the score. Let's say for example hashtag five. Which means wait for five time units here five nanoseconds, and let's say if we write something as hashtag five point zero one. Now this five represents nanosecond and zero one rep represents the picosecond scale, and that's how we mention in time scale, so that the test bench can use this for applying the values for with the delay specified, and that is how the action is taken here.

<p align="center">
  <img src="images/16.png" alt="16">
</p>

Here in the above example, we are at test benching the half adder circuit. So here, the value x y, yes c, are considered, and here we can see the dis design instantiation. We are saying that x goes to a, y goes to b, yes goes to sum, and c goes to carry of the half adder. Now once that's done, we will be doing or writing the stimulus part. Here, initial begin applies x equal to zero, y equal to zero immediately, and after ten time delays, the x value changes to x value is zero, y value is one, and similarly for other statements, and then followed by finish. And we can see here there is a monitor symbol. It's it can be either printing the value in console or for log purpose we use this  dollar monitor.

## clock generation

```

`timescale 1ns./1ps

reg clk1;
reg clk2;

always #5 clk1 = ~clk1;

```

## Arrays in verilog

<p align="center">
  <img src="images/17.png" alt="17">
</p>

Defining an array -> array[6] (compact declaration) = array[5:0] (verbise declaration)

reg[7:0] my_array[0:15] //Array of 16 elememts, each 8 bits wide

## Tasks & functions

<p align="center">
  <img src="images/18.png" alt="18">
</p>

<p align="center">
  <img src="images/19.png" alt="19">
</p>

Verilog vs system verilog

- System verilog has OOPS features
- extension of verilog
- provides advanced verification methodologies