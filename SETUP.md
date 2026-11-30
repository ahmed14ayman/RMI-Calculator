# RMI Calculator - Setup & Running Guide

This document explains how to configure and run the RMI Calculator application on two different computers.

## 1. Prerequisites

Both computers must have:

- Java JDK 21 or later.
- Network connectivity.
- Access to the project source code.

## 2. Project Structure

```text
RMI-Calculator/
│
├── common/
│   └── src/
│       └── CalculatorInterface.java
│
├── server/
│   └── src/
│       ├── CalculatorImplementation.java
│       └── Server.java
│
├── client/
│   └── src/
│       └── Client.java
│
├── README.md
├── SETUP.md
└── .gitignore
```

## 3. Network Configuration

The application uses two TCP ports:

| Port | Purpose |
|---|---|
| 1099 | RMI Registry |
| 1100 | Calculator Remote Object |

Both computers must be able to communicate over the network.

### Find the Server IP Address

On the Server computer, open PowerShell and execute:

```powershell
ipconfig
```

Find the IPv4 Address of the active network adapter.

Use this IP address in both `Server.java` and `Client.java`.

## 4. Server Setup

Perform these steps on Computer A.

### Step 1: Configure Server IP

In `Server.java`, configure:

```java
System.setProperty(
    "java.rmi.server.hostname",
    "SERVER_IP_ADDRESS"
);
```

Replace `SERVER_IP_ADDRESS` with the actual server IPv4 address.

### Step 2: Configure Firewall

Allow inbound TCP connections on ports 1099 and 1100.

### Step 3: Compile Server

From the project root directory, execute:

```powershell
javac -d server/out common/src/CalculatorInterface.java server/src/*.java
```

### Step 4: Start Server

```powershell
java -cp server/out Server
```

Keep the server running while clients are connected.

## 5. Client Setup

Perform these steps on Computer B.

### Step 1: Configure Server IP

In `Client.java`, configure the registry connection:

```java
LocateRegistry.getRegistry("SERVER_IP_ADDRESS", 1099);
```

Replace `SERVER_IP_ADDRESS` with Computer A's IPv4 address.

### Step 2: Compile Client

From the project root directory, execute:

```powershell
javac -d client/out common/src/CalculatorInterface.java client/src/*.java
```

### Step 3: Start Client

```powershell
java -cp client/out Client
```

## 6. Testing the Connection

Before starting the client, verify that both ports are reachable.

On Computer B, execute:

```powershell
Test-NetConnection SERVER_IP_ADDRESS -Port 1099
```

```powershell
Test-NetConnection SERVER_IP_ADDRESS -Port 1100
```

Both tests should return:

```text
TcpTestSucceeded : True
```

## 7. Troubleshooting

### Connection Refused

- Make sure the server is running.
- Verify that the IP address is correct.
- Check Windows Firewall rules.
- Verify that the required ports are open.

### Class Not Found

- Make sure the Java files were compiled successfully.
- Verify the output directory and classpath.

### Server Unavailable

- Make sure both computers are connected to the network.
- Verify that the server computer is reachable.

## 8. Important Notes

- The Server must be started before the Client.
- The Server and Client must use the same Remote Interface definition.
- Recompile the affected module after modifying Java source files.
- The Server computer must remain running while the Client is using the application.