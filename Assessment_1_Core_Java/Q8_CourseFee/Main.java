import java.util.Scanner;

abstract class Course {
    protected double fee;

    public Course(double fee) { this.fee = fee; }

    public abstract double calculateDiscount();
    public abstract String getCourseType();

    public double calculateFinalFee() { return fee - calculateDiscount(); }
}

class ProgrammingCourse extends Course {
    public ProgrammingCourse(double fee) { super(fee); }
    public double calculateDiscount() { return fee * 10 / 100; }
    public String getCourseType() { return "Programming"; }
}

class DataScienceCourse extends Course {
    public DataScienceCourse(double fee) { super(fee); }
    public double calculateDiscount() { return fee * 15 / 100; }
    public String getCourseType() { return "Data Science"; }
}

class CloudCourse extends Course {
    public CloudCourse(double fee) { super(fee); }
    public double calculateDiscount() { return fee * 5 / 100; }
    public String getCourseType() { return "Cloud"; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = Programming, 2 = Data Science, 3 = Cloud
        double fee = sc.nextDouble();
        Course course;
        if (choice == 1) {
            course = new ProgrammingCourse(fee);
        } else if (choice == 2) {
            course = new DataScienceCourse(fee);
        } else {
            course = new CloudCourse(fee);
        }
        System.out.println("Course Type: " + course.getCourseType());
        System.out.printf("%.2f%n", course.calculateDiscount());
        System.out.printf("%.2f%n", course.calculateFinalFee());
        sc.close();
    }
}
