package server.src;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public class Server {

    public static void main(String[] args) {

        try {

            System.setProperty(
                "java.rmi.server.hostname",
                 "localhost"
                );

            CalculatorImplementation calculator =
                    new CalculatorImplementation();

            Registry registry = LocateRegistry.createRegistry(1099);

            registry.rebind("CalculatorService", calculator);

            System.out.println("Calculator Server is running...");
            System.out.println("Waiting for client requests...");

        } catch (Exception e) {
            System.out.println("Server Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
