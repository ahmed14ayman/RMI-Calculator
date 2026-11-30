# RMI Calculator - Setup & Running Guide

This guide explains how to run the RMI Calculator on one computer or on two different computers. The server IP and ports are passed as script parameters, so you never need to edit Java files.

## 1. Prerequisites

Both computers need:

- Java JDK 21 or later (`javac -version` should work).
- Windows PowerShell.
- A network connection (both computers on the same network when using two machines).
- A copy of the project source code.

## 2. Project Structure

```text
RMI-Calculator/
|-- common/
|   `-- src/
|       `-- CalculatorInterface.java
|-- server/
|   |-- scripts/
|   |   |-- build-server.ps1
|   |   `-- run-server.ps1
|   `-- src/
|       |-- CalculatorImplementation.java
|       `-- Server.java
|-- client/
|   |-- scripts/
|   |   |-- build-client.ps1
|   |   `-- run-client.ps1
|   `-- src/
|       `-- Client.java
|-- README.md
|-- SETUP.md
`-- .gitignore
```

## 3. Configuration

| Setting | Parameter | Default | Used by |
|---|---|---|---|
| Server IP | `-ServerIP` | `localhost` | Server and Client |
| Registry Port | `-RegistryPort` | `1099` | Server and Client |
| Service Port | `-ServicePort` | `1100` | Server only |

- **Registry Port**: the port of the RMI Registry. The client connects to it first.
- **Service Port**: the port of the Calculator remote object. The registry gives it to the client automatically, so the client does not need it.
- **Server IP**: the address the server advertises to clients. It must be the server's real network IP when the client runs on another computer.

The scripts compile the code automatically before running, so there is no separate build step.

## 4. Quick Start (Server and Client on the same computer)

Open two PowerShell windows in the project root.

Window 1 (server):

```powershell
.\server\scripts\run-server.ps1
```

Window 2 (client):

```powershell
.\client\scripts\run-client.ps1
```

Both use `localhost`, port `1099` and port `1100`.

## 5. Running on Two Computers

### Computer A - Server

**Step 1: Open the firewall (once).** Open PowerShell as Administrator and run:

```powershell
New-NetFirewallRule -DisplayName "RMI Calculator" -Direction Inbound -Protocol TCP -LocalPort 1099,1100 -Action Allow
```

If you use custom ports, replace `1099,1100` with your ports. The rule is saved permanently, so you only need to do this once per port set.

**Step 2: Start the server.** From the project root:

```powershell
.\server\scripts\run-server.ps1 -ServerIP auto
```

`-ServerIP auto` detects the IP of the active network adapter. The script prints a line like:

```text
Clients should connect to: 192.168.1.10 (Registry Port: 1099)
```

Use that IP on the client.

To find the IP manually, run `ipconfig` and look for the `IPv4 Address` of your active adapter (Wi-Fi or Ethernet). Then run:

```powershell
.\server\scripts\run-server.ps1 -ServerIP 192.168.1.10
```

Keep the server running while clients are connected.

### Computer B - Client

**Step 1: Test that the ports are reachable** (replace the IP with the server's IP):

```powershell
Test-NetConnection 192.168.1.10 -Port 1099
Test-NetConnection 192.168.1.10 -Port 1100
```

Both must show `TcpTestSucceeded : True`.

**Step 2: Start the client:**

```powershell
.\client\scripts\run-client.ps1 -ServerIP 192.168.1.10
```

## 6. Using Custom Ports

Server:

```powershell
.\server\scripts\run-server.ps1 -ServerIP auto -RegistryPort 2000 -ServicePort 2001
```

Client (only the Registry Port is needed):

```powershell
.\client\scripts\run-client.ps1 -ServerIP 192.168.1.10 -RegistryPort 2000
```

Remember to allow the new ports in the server's firewall.

## 7. Troubleshooting

### Connection refused / timed out

- Make sure the server is running and was started before the client.
- Check that the IP is correct (the server prints it at startup).
- Make sure the firewall rule exists on the server (Section 5, Step 1).
- Run the `Test-NetConnection` checks from the client computer.
- Make sure both computers are on the same network.

### Client connects to the registry but the call fails

The server was probably started with `localhost` (or a wrong IP), so it advertised the wrong address to the client. Restart it with the real IP (`-ServerIP auto`).

### Wrong IP detected by `-ServerIP auto`

This can happen when VPN or virtual adapters (VirtualBox, VMware, Hyper-V) are active. Run `ipconfig`, pick the correct IPv4 address and pass it manually.

### Scripts cannot be run ("running scripts is disabled")

Allow scripts for the current PowerShell window only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Port already in use

Another server instance is still running, or another program uses the port. Close it, or start the server with different ports (Section 6).

### Build failed

- Check that the JDK is installed and `javac` is in `PATH`.
- Read the compiler error printed by the build script.

## 8. Important Notes

- Start the Server before the Client.
- Server and Client must use the same `CalculatorInterface`.
- The Server computer must stay on while clients are using it.
- On the same computer, no firewall rule is needed.
- Compiled output (`out/` folders and `.class` files) is ignored by Git and is rebuilt by the run scripts.