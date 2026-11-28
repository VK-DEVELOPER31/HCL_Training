import java.util.Scanner;

class Vehicle {
    private String vehicleType;
    private double dailyRate;

    public Vehicle(String vehicleType, double dailyRate) {
        this.vehicleType = vehicleType;
        this.dailyRate = dailyRate;
    }

    public String getVehicleType() { return vehicleType; }

    public double calculateRentalCharge(int days) { return dailyRate * days; }
}

class Car extends Vehicle {
    public Car() { super("Car", 1500); }

    @Override
    public String getVehicleType() { return "Car"; }
}

class Bike extends Vehicle {
    public Bike() { super("Bike", 600); }

    @Override
    public String getVehicleType() { return "Bike"; }
}

class Truck extends Vehicle {
    public Truck() { super("Truck", 3000); }

    @Override
    public String getVehicleType() { return "Truck"; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = Car, 2 = Bike, 3 = Truck
        int days = sc.nextInt();
        Vehicle vehicle;
        if (choice == 1) {
            vehicle = new Car();
        } else if (choice == 2) {
            vehicle = new Bike();
        } else {
            vehicle = new Truck();
        }
        System.out.println("Vehicle Type: " + vehicle.getVehicleType());
        System.out.printf("%.2f%n", vehicle.calculateRentalCharge(days));
        sc.close();
    }
}
