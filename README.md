# RMI Calculator Application

A simple Calculator Application built using **Java RMI (Remote Method Invocation)** to demonstrate the fundamentals of Distributed Systems and Client-Server Architecture.

The application allows a client to perform arithmetic operations remotely by invoking methods hosted on a separate Java RMI server.

## Project Overview

This project demonstrates how two independent Java applications communicate over a network using Java RMI.

The client sends arithmetic requests to the server, the server executes the requested operations, and the results are returned to the client.

## Features

- Addition
- Subtraction
- Multiplication
- Division
- Remote method invocation using Java RMI
- Client-Server communication
- Remote object registration using RMI Registry
- Division-by-zero handling

## Technologies Used

- Java 21 (OpenJDK)
- Java RMI
- Object-Oriented Programming (OOP)
- Client-Server Architecture

## Project Structure

```text
RMI-Calculator/
│
├── CalculatorInterface.java
├── CalculatorImplementation.java
├── Server.java
├── Client.java
└── README.md
```

## Prerequisites

- Java Development Kit (JDK) 21 or later
- Terminal or Command Prompt

## How to Run

### 1. Clone the Repository

```bash
git clone <repository-url>
```

### 2. Navigate to the Project Directory

```bash
cd RMI-Calculator
```

### 3. Compile the Java Files

```bash
javac *.java
```

### 4. Start the RMI Server

Open a terminal and run:

```bash
java Server
```

The server will start and register the calculator service using the RMI Registry on port `1099`.

### 5. Start the Client

Open another terminal in the project directory and run:

```bash
java Client
```

The client will connect to the RMI server and allow users to perform arithmetic operations.

## Example

```text
===== RMI CALCULATOR =====
1. Addition
2. Subtraction
3. Multiplication
4. Division
0. Exit

Choose operation: 1
Enter first number: 20
Enter second number: 10

Result = 30.0
```

## Learning Objectives

This project was developed as a practical application of Distributed Systems concepts, including:

- Remote Method Invocation (RMI).
- Distributed Client-Server Communication.
- Remote Interfaces and Objects.
- RMI Registry and Service Lookup.
- Network-based Method Invocation.

## Academic Context

Developed as a practical project for the **Distributed Systems** course.