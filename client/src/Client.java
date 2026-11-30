package client.src;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.Scanner;

import common.src.CalculatorInterface;

public class Client {

    public static void main(String[] args) {

        try {
            String serverIP = args.length > 0 ? args[0] : "localhost";
            int registryPort = args.length > 1 ? Integer.parseInt(args[1]) : 1099;

            Registry registry =
            LocateRegistry.getRegistry(serverIP, registryPort);

            CalculatorInterface calculator =
                    (CalculatorInterface) registry.lookup("CalculatorService");

            Scanner scanner = new Scanner(System.in);

            while (true) {

                System.out.println("\n===== RMI CALCULATOR =====");
                System.out.println("1. Addition");
                System.out.println("2. Subtraction");
                System.out.println("3. Multiplication");
                System.out.println("4. Division");
                System.out.println("0. Exit");
                System.out.print("Choose operation: ");

                int choice = scanner.nextInt();

                if (choice == 0) {
                    System.out.println("Goodbye!");
                    break;
                }

                if (choice < 1 || choice > 4) {
                    System.out.println("Invalid choice!");
                    continue;
                }

                System.out.print("Enter first number: ");
                double a = scanner.nextDouble();

                System.out.print("Enter second number: ");
                double b = scanner.nextDouble();

                double result;

                switch (choice) {

                    case 1:
                        result = calculator.add(a, b);
                        break;

                    case 2:
                        result = calculator.subtract(a, b);
                        break;

                    case 3:
                        result = calculator.multiply(a, b);
                        break;

                    case 4:
                        result = calculator.divide(a, b);
                        break;

                    default:
                        continue;
                }

                System.out.println("Result = " + result);
            }

            scanner.close();

        } catch (ArithmeticException e) {
            System.out.println("Calculation Error: " + e.getMessage());

        } catch (Exception e) {
            System.out.println("Client Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
