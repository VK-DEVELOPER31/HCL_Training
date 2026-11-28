import java.util.Scanner;

class Product {
    protected String name;
    protected double price;

    public Product(String name, double price) {
        this.name = name;
        this.price = price;
    }

    public double calculateDiscount() { return 0; }

    public double calculateFinalPrice() { return price - calculateDiscount(); }

    public String getCategory() { return "General"; }
}

class ElectronicsProduct extends Product {
    public ElectronicsProduct(String name, double price) { super(name, price); }

    @Override
    public double calculateDiscount() { return price * 12 / 100; }

    @Override
    public String getCategory() { return "Electronics"; }
}

class ClothingProduct extends Product {
    public ClothingProduct(String name, double price) { super(name, price); }

    @Override
    public double calculateDiscount() { return price * 20 / 100; }

    @Override
    public String getCategory() { return "Clothing"; }
}

class GroceryProduct extends Product {
    public GroceryProduct(String name, double price) { super(name, price); }

    @Override
    public double calculateDiscount() { return price * 5 / 100; }

    @Override
    public String getCategory() { return "Grocery"; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = Electronics, 2 = Clothing, 3 = Grocery
        String name = sc.next();
        double price = sc.nextDouble();
        Product product;
        if (choice == 1) {
            product = new ElectronicsProduct(name, price);
        } else if (choice == 2) {
            product = new ClothingProduct(name, price);
        } else {
            product = new GroceryProduct(name, price);
        }
        System.out.println("Product: " + product.name);
        System.out.println("Category: " + product.getCategory());
        System.out.printf("%.2f%n", product.calculateDiscount());
        System.out.printf("%.2f%n", product.calculateFinalPrice());
        sc.close();
    }
}
