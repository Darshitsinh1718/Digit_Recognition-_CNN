# CNN-Based Handwritten Digit Recognizer on FPGA

A hardware-accelerated handwritten digit recognition system implemented using a Convolutional Neural Network (CNN) on the Nexys A7 FPGA. The project combines Deep Learning and Digital Hardware Design by deploying a CNN architecture in Verilog HDL for real-time handwritten digit classification.

---

## Project Overview

This project implements a Convolutional Neural Network (CNN) for recognizing handwritten digits from the MNIST dataset. The CNN is first trained in software and then implemented in hardware using Verilog HDL. The design is deployed on the Nexys A7 FPGA board, enabling real-time inference through dedicated hardware modules.

The system demonstrates how Machine Learning models can be integrated with FPGA-based hardware acceleration for embedded AI applications.

---

## Features

- Handwritten digit recognition using CNN
- MNIST dataset support
- Verilog HDL implementation
- FPGA deployment on Nexys A7
- Convolution, ReLU, Max-Pooling, Fully Connected, and Argmax modules
- Vivado simulation and synthesis
- Real-time hardware inference
- End-to-end software-to-hardware workflow

---

## CNN Architecture

Input Image (28×28)

↓
Convolution Layer

↓
ReLU Activation

↓
Max-Pooling Layer

↓
Fully Connected Layer

↓
Argmax Classification

↓
Predicted Digit (0–9)

---

## Hardware Platform

- FPGA Board: Digilent Nexys A7
- FPGA Device: Xilinx Artix-7
- HDL: Verilog
- Development Tool: Xilinx Vivado Design Suite
- Clock Frequency: 100 MHz

---

## Software Tools

- Python
- TensorFlow / Keras
- NumPy
- VS Code
- Xilinx Vivado

---

## Dataset

### MNIST Dataset

- 60,000 training images
- 10,000 testing images
- Grayscale images
- Resolution: 28 × 28 pixels
- Classes: Digits 0–9

Official Dataset:
http://yann.lecun.com/exdb/mnist/

---

## Project Structure

```text
CNN-Digit-Recognizer/
│
├── README.md
├── Report.pdf
│
├── python/
│   ├── train_cnn.py
│   ├── extract_weights.py
│   └── generate_input.py
│
├── verilog/
│   ├── top_module.v
│   ├── convolution.v
│   ├── relu.v
│   ├── maxpool.v
│   ├── fc_layer.v
│   ├── argmax.v
│   └── seven_segment.v
│
├── simulation/
│   ├── testbench.v
│   └── waveform.png
│
├── images/
│   ├── architecture.png
│   ├── simulation.png
│   ├── vscode_output.png
│   └── fpga_output.jpg
│
└── constraints/
    └── nexys_a7.xdc
```

---

## Verilog RTL Modules

### Convolution Module
Performs feature extraction by applying convolution filters to the input image.

### ReLU Module
Introduces non-linearity by removing negative values.

### Max-Pooling Module
Reduces feature map dimensions while preserving important features.

### Fully Connected Layer
Performs classification using extracted features.

### Argmax Module
Selects the digit with the highest output score.

---

## Verification

The design was verified through:

- Functional simulation in Vivado
- RTL verification
- VS Code output validation
- FPGA hardware testing

The predicted output was successfully displayed on the Nexys A7 seven-segment display.

---

## Results

- Successful CNN implementation in Verilog HDL
- Correct digit classification from MNIST inputs
- Consistent outputs across simulation and hardware
- Successful FPGA deployment and testing
- Real-time inference on FPGA

---

## Documentation

📄 **Project Report**

[View Full Project Report](./CNN_Based_Handwritten_Digit_Recognizer.pdf)

---

## Learning Outcomes

- Convolutional Neural Networks (CNNs)
- FPGA Design Flow
- Verilog HDL Development
- RTL Design and Verification
- Hardware Acceleration for AI
- Vivado Design Suite
- Embedded Machine Learning

---

## Future Improvements

- Support deeper CNN architectures
- Improve classification accuracy
- Add UART-based image input
- Implement multiple convolution layers
- Optimize FPGA resource utilization
- Real-time camera integration

---

## References

1. Ian Goodfellow, Yoshua Bengio, Aaron Courville – *Deep Learning*
2. Patterson & Hennessy – *Computer Organization and Design*
3. Samir Palnitkar – *Verilog HDL: A Guide to Digital Design and Synthesis*

---

## Author

**Darshit Chavda**

B.Tech Computer Science and Engineering  
Indian Institute of Information Technology Vadodara (IIITV)

GitHub: https://github.com/Darshitsinh1718


**Daksh**

B.Tech Computer Science and Engineering  
Indian Institute of Information Technology Vadodara (IIITV)

GitHub: https://github.com/dakshshakyaa

---
