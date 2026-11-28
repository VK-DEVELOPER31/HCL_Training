# Assessment 1 – Core Java Checkpoint

This project contains 10 standalone Java programs from the Core Java OOPS Assessment. Each program lives in its own folder as `Main.java` and compiles and runs independently. The code is beginner-friendly and uses only `java.util.Scanner`.

## Requirements

- **JDK 8 or higher** (JDK 17 or 21 recommended). Check with:

```bash
java -version
javac -version
```

## Programs and OOPS concepts

| # | Folder | Program | OOPS concepts covered |
|---|--------|---------|-----------------------|
| 1 | `Q1_EmployeeSalary` | Employee Salary Processing | Abstract class, encapsulation (private fields + getters), abstract method, inheritance, runtime polymorphism |
| 2 | `Q2_BankingAccount` | Banking Account Management | Inheritance, method overriding (`calculateFinalBalance()`), runtime polymorphism |
| 3 | `Q3_OnlinePayment` | Online Payment Processing | Interface, multiple implementations, polymorphism (2% / 0.5% / 1% fee) |
| 4 | `Q4_VehicleRental` | Vehicle Rental System | Inheritance, `super()` constructor call, overriding `getVehicleType()`, inherited method reuse |
| 5 | `Q5_EmployeeBonus` | Employee Performance Bonus | Inheritance, method overriding and method overloading, polymorphism |
| 6 | `Q6_FoodDelivery` | Food Delivery Order | Inheritance, overriding `calculateDeliveryCharge()`, polymorphism |
| 7 | `Q7_AccessControl` | Access and Permission System | Interface (`getRole`, `getAccessLevel`, `canAccess`), polymorphism, boolean result |
| 8 | `Q8_CourseFee` | Online Course Fee Calculation | Abstract class, abstract methods, polymorphism (10% / 15% / 5% discount) |
| 9 | `Q9_HospitalBilling` | Hospital Billing System | Abstract class, overriding, polymorphism, extra charges in a subclass only |
| 10 | `Q10_ProductPricing` | E-Commerce Product Pricing | Inheritance, overriding `calculateDiscount()`, polymorphism (12% / 20% / 5%) |

## How to compile and run

Each program is compiled and run from inside its own folder:

```bash
cd Q1_EmployeeSalary
javac Main.java
java Main
```

Replace `Q1_EmployeeSalary` with any other folder name (`Q2_BankingAccount`, `Q3_OnlinePayment`, ..., `Q10_ProductPricing`).

## Input formats and sample runs

Programs read from standard input using `Scanner`. All money values print with two decimals.

| Program | Input (space or newline separated) | Sample input | Sample output |
|---------|-------------------------------------|--------------|---------------|
| Q1 | `type id name` then Full-time (1): `basic allowances` / Contract (2): `days dailyRate` | `1 101 Arun 50000 10000` | `Employee ID: 101`, `Employee Name: Arun`, `60000.00` |
| Q2 | `type name balance` then Savings (1): `interestRate` / Current (2): `overdraft` | `1 Ravi 10000 5` | `10500.00` |
| Q3 | `type amount` (1 Credit Card, 2 UPI, 3 Wallet) | `1 1000` | `20.00` (fee), `1020.00` (final) |
| Q4 | `type days` (1 Car, 2 Bike, 3 Truck) | `1 3` | `Vehicle Type: Car`, `4500.00` |
| Q5 | `type basic value` (1 Technical: value = rating, 2 Sales: value = sales amount) | `1 30000 4` | `2400.00` (bonus), `32400.00` (total) |
| Q6 | `type amount` (1 Regular, 2 Express) | `2 500` | `605.00` |
| Q7 | `type requiredLevel` (1 Developer, 2 Manager, 3 Administrator) | `1 2` | `Role: Developer`, `Access Level: 1`, `false` |
| Q8 | `type fee` (1 Programming, 2 Data Science, 3 Cloud) | `2 10000` | `Course Type: Data Science`, `1500.00`, `8500.00` |
| Q9 | `type` (1 General, 2 Specialist, 3 Emergency + `testCharges`) | `3 800` | `2300.00` |
| Q10 | `type name price` (1 Electronics, 2 Clothing, 3 Grocery) | `1 Laptop 50000` | `Product: Laptop`, `Category: Electronics`, `6000.00`, `44000.00` |

### Formulas used

- Q1: Full-time = basic + allowances; Contract = days × dailyRate
- Q2: Savings = balance + balance × rate / 100; Current = balance − overdraft
- Q3: final = amount + fee
- Q4: charge = dailyRate × days (Car ₹1500, Bike ₹600, Truck ₹3000)
- Q5: Technical bonus = basic × rating × 2 / 100; Sales bonus = sales × 3 / 100; total = basic + bonus
- Q6: Regular = amount + 40; Express = amount + 80 + 5% of amount
- Q7: `canAccess(required)` is true when the role's level ≥ required level
- Q8 / Q10: final = amount − discount
- Q9: General ₹500, Specialist ₹1000, Emergency ₹1500 + test charges
