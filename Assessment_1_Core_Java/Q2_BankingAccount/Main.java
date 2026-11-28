import java.util.Scanner;

class BankAccount {
    protected String accountHolder;
    protected double balance;

    public BankAccount(String accountHolder, double balance) {
        this.accountHolder = accountHolder;
        this.balance = balance;
    }

    public double calculateFinalBalance() { return balance; }
}

class SavingsAccount extends BankAccount {
    private double interestRate;

    public SavingsAccount(String holder, double balance, double interestRate) {
        super(holder, balance);
        this.interestRate = interestRate;
    }

    @Override
    public double calculateFinalBalance() {
        return balance + (balance * interestRate / 100);
    }
}

class CurrentAccount extends BankAccount {
    private double overdraftAmount;

    public CurrentAccount(String holder, double balance, double overdraftAmount) {
        super(holder, balance);
        this.overdraftAmount = overdraftAmount;
    }

    @Override
    public double calculateFinalBalance() {
        return balance - overdraftAmount;
    }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int type = sc.nextInt();   // 1 = Savings, 2 = Current
        String name = sc.next();
        double balance = sc.nextDouble();
        BankAccount account;
        if (type == 1) {
            double rate = sc.nextDouble();
            account = new SavingsAccount(name, balance, rate);
        } else {
            double overdraft = sc.nextDouble();
            account = new CurrentAccount(name, balance, overdraft);
        }
        System.out.printf("%.2f%n", account.calculateFinalBalance());
        sc.close();
    }
}
