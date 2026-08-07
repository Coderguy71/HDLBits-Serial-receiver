# HDLBits - Serial Receiver + Datapath Answer

## Overview

This Verilog code is the answer to **FSM Serial** and **FSM SerialData** on HDLBits.

This code was **extremely** annoying to debug because of the specific amount of bits received AND the **SINGLE clock cycle pulse** that the output `done` is being checked on. Also **LSB** is first! 

This code is to help anyone else struggling with this question!

---

## Questions

> In many (older) serial communications protocols, each data byte is sent along with a start bit and a stop bit, to help the receiver delimit bytes from the stream of bits. One common scheme is to use one start bit (0), 8 data bits, and 1 stop bit (1). The line is also at logic 1 when nothing is being transmitted (idle).
>
> Design a finite state machine that will identify when bytes have been correctly received when given a stream of bits. It needs to identify the start bit, wait for all 8 data bits, then verify that the stop bit was correct. If the stop bit does not appear when expected, the FSM must wait until it finds a stop bit before attempting to receive the next byte.

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

> Now that you have a finite state machine that can identify when bytes are correctly received in a serial bitstream, add a datapath that will output the correctly-received data byte. out_byte needs to be valid when done is 1, and is don't-care otherwise.

> Note that the serial protocol sends the least significant bit first.


---
