import java.util.Scanner;

class Employee {
    protected double basicSalary;

    public Employee(double basicSalary) { this.basicSalary = basicSalary; }

    // Method to be overridden
    public double calculateBonus() { return 0; }

    // Overloaded method: base bonus plus an extra fixed amount
    public double calculateBonus(double extraAmount) { return calculateBonus() + extraAmount; }

    public double calculateTotalEarnings() { return basicSalary + calculateBonus(); }
}

class TechnicalEmployee extends Employee {
    private double rating;

    public TechnicalEmployee(double basicSalary, double rating) {
        super(basicSalary);
        this.rating = rating;
    }

    @Override
    public double calculateBonus() { return basicSalary * rating * 2 / 100; }
}

class SalesEmployee extends Employee {
    private double salesAmount;

    public SalesEmployee(double basicSalary, double salesAmount) {
        super(basicSalary);
        this.salesAmount = salesAmount;
    }

    @Override
    public double calculateBonus() { return salesAmount * 3 / 100; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int type = sc.nextInt();   // 1 = Technical, 2 = Sales
        double basic = sc.nextDouble();
        double value = sc.nextDouble();   // rating (Technical) or sales amount (Sales)
        Employee emp;
        if (type == 1) {
            emp = new TechnicalEmployee(basic, value);
        } else {
            emp = new SalesEmployee(basic, value);
        }
        System.out.printf("%.2f%n", emp.calculateBonus());
        System.out.printf("%.2f%n", emp.calculateTotalEarnings());
        sc.close();
    }
}
