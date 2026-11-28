import java.util.Scanner;

abstract class Employee {
    private int employeeId;
    private String employeeName;

    public Employee(int employeeId, String employeeName) {
        this.employeeId = employeeId;
        this.employeeName = employeeName;
    }

    public int getEmployeeId() { return employeeId; }
    public String getEmployeeName() { return employeeName; }

    public abstract double calculateSalary();
}

class FullTimeEmployee extends Employee {
    private double basicSalary;
    private double allowances;

    public FullTimeEmployee(int id, String name, double basicSalary, double allowances) {
        super(id, name);
        this.basicSalary = basicSalary;
        this.allowances = allowances;
    }

    public double calculateSalary() { return basicSalary + allowances; }
}

class ContractEmployee extends Employee {
    private int daysWorked;
    private double dailyRate;

    public ContractEmployee(int id, String name, int daysWorked, double dailyRate) {
        super(id, name);
        this.daysWorked = daysWorked;
        this.dailyRate = dailyRate;
    }

    public double calculateSalary() { return daysWorked * dailyRate; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int type = sc.nextInt();   // 1 = Full-time, 2 = Contract
        int id = sc.nextInt();
        String name = sc.next();
        Employee emp;
        if (type == 1) {
            double basic = sc.nextDouble();
            double allowances = sc.nextDouble();
            emp = new FullTimeEmployee(id, name, basic, allowances);
        } else {
            int days = sc.nextInt();
            double rate = sc.nextDouble();
            emp = new ContractEmployee(id, name, days, rate);
        }
        System.out.println("Employee ID: " + emp.getEmployeeId());
        System.out.println("Employee Name: " + emp.getEmployeeName());
        System.out.printf("%.2f%n", emp.calculateSalary());
        sc.close();
    }
}
