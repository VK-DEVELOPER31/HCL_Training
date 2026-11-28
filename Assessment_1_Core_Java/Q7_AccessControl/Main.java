import java.util.Scanner;

interface AccessControl {
    String getRole();
    int getAccessLevel();
    boolean canAccess(int requiredLevel);
}

class Developer implements AccessControl {
    public String getRole() { return "Developer"; }
    public int getAccessLevel() { return 1; }
    public boolean canAccess(int requiredLevel) { return getAccessLevel() >= requiredLevel; }
}

class Manager implements AccessControl {
    public String getRole() { return "Manager"; }
    public int getAccessLevel() { return 2; }
    public boolean canAccess(int requiredLevel) { return getAccessLevel() >= requiredLevel; }
}

class Administrator implements AccessControl {
    public String getRole() { return "Administrator"; }
    public int getAccessLevel() { return 3; }
    public boolean canAccess(int requiredLevel) { return getAccessLevel() >= requiredLevel; }
}

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int choice = sc.nextInt();   // 1 = Developer, 2 = Manager, 3 = Administrator
        int requiredLevel = sc.nextInt();
        AccessControl user;
        if (choice == 1) {
            user = new Developer();
        } else if (choice == 2) {
            user = new Manager();
        } else {
            user = new Administrator();
        }
        System.out.println("Role: " + user.getRole());
        System.out.println("Access Level: " + user.getAccessLevel());
        System.out.println(user.canAccess(requiredLevel));
        sc.close();
    }
}
