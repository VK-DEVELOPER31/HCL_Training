import java.util.Scanner;

interface Payment {
    double calculateFee(double amount);
    double calculateFinalAmount(double amount);
}

class CreditCardPayment implements Payment {
    public double calculateFee(double amount) { return amount * 2 / 100; }
    public double calculateFinalAmount(double amount) { return amount + calculateFee(amount); }
}

class UpiPayment implements Payment {
    public double calculateFee(double amount) { return amount * 0.5 / 100; }
    public double calculateFinalAmount(double amount) { return amount + calculateFee(amount); }
}

class WalletPayment implements Payment {
    public double calculateFee(double amount) { return amount * 1 / 100; }
    public double calculateFinalAmount(double amount) { return amount + calculateFee(amount); }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = Credit Card, 2 = UPI, 3 = Wallet
        double amount = sc.nextDouble();
        Payment payment;
        if (choice == 1) {
            payment = new CreditCardPayment();
        } else if (choice == 2) {
            payment = new UpiPayment();
        } else {
            payment = new WalletPayment();
        }
        System.out.printf("%.2f%n", payment.calculateFee(amount));
        System.out.printf("%.2f%n", payment.calculateFinalAmount(amount));
        sc.close();
    }
}
