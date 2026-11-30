package server.src;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public class Server {

    public static void main(String[] args) {

        try {
            // Configuration (from args, with defaults)
            String serverIP = args.length > 0 ? args[0] : "localhost";
            int registryPort = args.length > 1 ? Integer.parseInt(args[1]) : 1099;
            int servicePort = args.length > 2 ? Integer.parseInt(args[2]) : 1100;

            // IP advertised to clients (must be set before exporting the object)
            System.setProperty("java.rmi.server.hostname", serverIP);

            CalculatorImplementation calculator =
                    new CalculatorImplementation(servicePort);

            Registry registry = LocateRegistry.createRegistry(registryPort);

            registry.rebind("CalculatorService", calculator);

            System.out.println("Calculator Server is running...");
            System.out.println("Server IP: " + serverIP);
            System.out.println("Registry Port: " + registryPort);
            System.out.println("Service Port: " + servicePort);
            System.out.println("Waiting for client requests...");

        } catch (Exception e) {
            System.out.println("Server Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}