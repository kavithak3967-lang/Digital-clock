# Digital Clock Using Verilog HDL

## 📌 Project Overview

This project implements a **24-hour Digital Clock** using Verilog HDL.

The digital clock displays time in the format:

```text
HH : MM : SS
```

where:

* `HH` represents hours from 00 to 23
* `MM` represents minutes from 00 to 59
* `SS` represents seconds from 00 to 59

The design uses a clock divider to generate a one-second timing signal and counters to maintain the hours, minutes, and seconds.

The project includes:

* Verilog digital clock design
* 24-hour time format
* Reset functionality
* Verilog testbench
* Simulation
* Waveform generation

---

## 🎯 Objectives

The main objectives of this project are:

1. To design a digital clock using Verilog HDL.
2. To understand clock division.
3. To implement seconds, minutes, and hours counters.
4. To create a 24-hour clock.
5. To verify the design using a testbench.
6. To analyze the simulation waveform.

---

## ⚙️ Clock Specifications

| Parameter   | Value       |
| ----------- | ----------- |
| Clock Type  | Digital     |
| Time Format | 24-hour     |
| Hours       | 00–23       |
| Minutes     | 00–59       |
| Seconds     | 00–59       |
| Reset       | Synchronous |
| HDL         | Verilog     |

---

## 🕐 Clock Operation

The clock operates using three counters:

```text
Seconds → 00 to 59
Minutes → 00 to 59
Hours   → 00 to 23
```

The sequence is:

```text
00:00:00
00:00:01
00:00:02
...
00:00:59
00:01:00
...
00:59:59
01:00:00
...
23:59:59
00:00:00
```

After `23:59:59`, the clock rolls over to:

```text
00:00:00
```

---

## 🧠 Block Diagram

```text
                    ┌───────────────────┐
                    │   Clock Divider   │
                    │                   │
       clk ────────►│ Generate 1-sec     │
                    │ timing pulse      │
                    └─────────┬─────────┘
                              │
                              ▼
                    ┌───────────────────┐
                    │ Seconds Counter   │
                    │     00 - 59       │
                    └─────────┬─────────┘
                              │
                              ▼
                    ┌───────────────────┐
                    │ Minutes Counter   │
                    │     00 - 59       │
                    └─────────┬─────────┘
                              │
                              ▼
                    ┌───────────────────┐
                    │  Hours Counter    │
                    │     00 - 23       │
                    └───────────────────┘
```

---

## 🔌 Inputs and Outputs

### Inputs

| Signal  | Width | Description                  |
| ------- | ----: | ---------------------------- |
| `clk`   | 1 bit | System clock                 |
| `reset` | 1 bit | Resets the clock to 00:00:00 |

### Outputs

| Signal    |  Width | Description   |
| --------- | -----: | ------------- |
| `hours`   | 5 bits | Hours, 0–23   |
| `minutes` | 6 bits | Minutes, 0–59 |
| `seconds` | 6 bits | Seconds, 0–59 |

---

## ⏱️ Clock Divider

In real hardware, the input clock may operate at a much higher frequency, such as 50 MHz or 100 MHz.

The clock divider counts input clock cycles and generates a one-second enable pulse.

For a 50 MHz clock:

```text
50,000,000 clock cycles = 1 second
```

For simulation, a smaller divider value is used so that the clock can be observed quickly.

The parameter `CLK_FREQ` can be changed for different FPGA clock frequencies.

---

## 📊 Time Counting Logic

### Seconds

Seconds count from:

```text
00 → 59
```

When seconds reach 59:

```text
seconds = 00
minutes = minutes + 1
```

### Minutes

Minutes count from:

```text
00 → 59
```

When minutes reach 59:

```text
minutes = 00
hours = hours + 1
```

### Hours

Hours count from:

```text
00 → 23
```

When hours reach 23:

```text
hours = 00
```

---

## 📁 Project Structure

```text
Digital-Clock-Verilog/
│
├── README.md
│
├── src/
│   └── digital_clock.v
│
├── testbench/
│   └── digital_clock_tb.v
│
└── simulation/
    └── simulation_results.txt
```

---

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

The project can also be simulated using:

* ModelSim
* QuestaSim
* Vivado
* Other Verilog-compatible simulators

---

## ▶️ Simulation

### Compile

From the project directory:

```bash
iverilog -o digital_clock_sim src/digital_clock.v testbench/digital_clock_tb.v
```

### Run

```bash
vvp digital_clock_sim
```

### View Waveform

The testbench generates:

```text
digital_clock.vcd
```

Open it using:

```bash
gtkwave digital_clock.vcd
```

---

## 🧪 Testbench Verification

The testbench verifies:

1. Reset operation.
2. Seconds counting.
3. Minutes rollover.
4. Hours rollover.
5. 24-hour rollover.

The simulation starts from:

```text
00:00:00
```

and verifies that the clock advances correctly.

A rollover test verifies:

```text
23:59:59 → 00:00:00
```

---

## 📊 Expected Simulation Results

Example:

```text
DIGITAL CLOCK SIMULATION
========================

Time = 00:00:00
Time = 00:00:01
Time = 00:00:02
Time = 00:00:03
...
Time = 00:00:59
Time = 00:01:00

24-HOUR ROLLOVER TEST
Time = 23:59:58
Time = 23:59:59
Time = 00:00:00

========================
DIGITAL CLOCK TEST PASSED
========================
```

---

## 📈 Simulation Waveform

The following signals can be observed in GTKWave:

```text
clk
reset
hours
minutes
seconds
```

The waveform demonstrates the relationship between the input clock and the three time counters.

For example:

```text
hours   = 05
minutes = 23
seconds = 41
```

represents:

```text
05:23:41
```

---

## 🌐 Applications

Digital clocks are used in:

* Digital watches
* Alarm clocks
* Microwave ovens
* Computers
* Embedded systems
* FPGA projects
* Electronic appliances
* Industrial control systems

---

## 📚 Learning Outcomes

After completing this project, the following concepts are understood:

* Digital clock design
* Verilog HDL
* Sequential logic
* Counters
* Clock division
* Frequency scaling
* Reset operation
* Cascaded counters
* 24-hour time representation
* Testbench development
* Simulation
* Waveform analysis

---

## 🚀 Future Improvements

The project can be extended by adding:

* Alarm functionality
* 12/24-hour format selection
* Seven-segment display output
* Time-setting buttons
* Stopwatch mode
* Countdown timer
* AM/PM indicator
* FPGA board implementation
* Adjustable clock frequency

---

## 👨‍💻 Author

**24-Hour Digital Clock Using Verilog HDL**

Digital Electronics / FPGA / Verilog HDL Educational Project.

---

## 📜 License

This project is intended for educational purposes.
