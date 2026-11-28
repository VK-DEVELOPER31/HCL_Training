import java.util.Scanner;

class Delivery {
    protected double orderAmount;

    public Delivery(double orderAmount) { this.orderAmount = orderAmount; }

    public double calculateDeliveryCharge() { return orderAmount; }
}

class RegularDelivery extends Delivery {
    public RegularDelivery(double orderAmount) { super(orderAmount); }

    @Override
    public double calculateDeliveryCharge() { return orderAmount + 40; }
}

class ExpressDelivery extends Delivery {
    public ExpressDelivery(double orderAmount) { super(orderAmount); }

    @Override
    public double calculateDeliveryCharge() {
        return orderAmount + 80 + (orderAmount * 5 / 100);
    }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = Regular, 2 = Express
        double amount = sc.nextDouble();
        Delivery delivery;
        if (choice == 1) {
            delivery = new RegularDelivery(amount);
        } else {
            delivery = new ExpressDelivery(amount);
        }
        System.out.printf("%.2f%n", delivery.calculateDeliveryCharge());
        sc.close();
    }
}
