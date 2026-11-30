package server.src;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;

import common.src.CalculatorInterface;

public class CalculatorImplementation
        extends UnicastRemoteObject
        implements CalculatorInterface {

    public CalculatorImplementation(int servicePort) throws RemoteException {
        super(servicePort);
    }

    @Override
    public double add(double a, double b) throws RemoteException {
        return a + b;
    }

    @Override
    public double subtract(double a, double b) throws RemoteException {
        return a - b;
    }

    @Override
    public double multiply(double a, double b) throws RemoteException {
        return a * b;
    }

    @Override
    public double divide(double a, double b) throws RemoteException {
        if (b == 0) {
            throw new ArithmeticException("Cannot divide by zero");
        }

        return a / b;
    }
}
