import java.util.Scanner;

abstract class Doctor {
    protected double consultationFee;

    public Doctor(double consultationFee) { this.consultationFee = consultationFee; }

    public abstract double calculateBill();
}

class GeneralPhysician extends Doctor {
    public GeneralPhysician() { super(500); }

    public double calculateBill() { return consultationFee; }
}

class Specialist extends Doctor {
    public Specialist() { super(1000); }

    public double calculateBill() { return consultationFee; }
}

class EmergencyDoctor extends Doctor {
    private double testCharges;

    public EmergencyDoctor(double testCharges) {
        super(1500);
        this.testCharges = testCharges;
    }

    public double calculateBill() { return consultationFee + testCharges; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = General Physician, 2 = Specialist, 3 = Emergency Doctor
        Doctor doctor;
        if (choice == 1) {
            doctor = new GeneralPhysician();
        } else if (choice == 2) {
            doctor = new Specialist();
        } else {
            double testCharges = sc.nextDouble();
            doctor = new EmergencyDoctor(testCharges);
        }
        System.out.printf("%.2f%n", doctor.calculateBill());
        sc.close();
    }
}
