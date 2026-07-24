import java.util.InputMismatchException;
import java.util.Scanner;

public class FinSafeApp {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        System.out.println("=========================================");
        System.out.println("     Welcome to FinSafe Digital Wallet   ");
        System.out.println("=========================================");

        // Create a demo account
        Account account = new Account("Rahul Sharma", 5000.00);
        System.out.println("Account created for: " + account.getAccountHolder());
        System.out.printf("Opening Balance   : Rs. %.2f%n", account.getBalance());
        System.out.println();

        boolean running = true;

        while (running) {
            printMenu();

            int choice = -1;
            try {
                System.out.print("Enter your choice: ");
                choice = scanner.nextInt();
            } catch (InputMismatchException e) {
                System.out.println("[ERROR] Invalid input. Please enter a number.\n");
                scanner.nextLine(); // flush buffer
                continue;
            }

            switch (choice) {

                case 1: // Deposit
                    try {
                        System.out.print("Enter deposit amount: Rs. ");
                        double depositAmt = scanner.nextDouble();
                        account.deposit(depositAmt);

                    } catch (IllegalArgumentException e) {
                        System.out.println("[ERROR] " + e.getMessage());
                    }
                    break;

                case 2: // Withdraw
                    try {
                        System.out.print("Enter withdrawal amount: Rs. ");
                        double withdrawAmt = scanner.nextDouble();
                        account.processTransaction(withdrawAmt);

                    } catch (IllegalArgumentException e) {
                        System.out.println("[ERROR] " + e.getMessage());

                    } catch (InSufficientFundsException e) {
                        System.out.println("[ALERT] " + e.getMessage());
                        System.out.printf(
                                "        Shortfall amount: Rs. %.2f%n",
                                e.getShortfall());
                    }
                    break;

                case 3: // Mini Statement
                    account.printMiniStatement();
                    break;

                case 4: // Exit
                    System.out.println("\nThank you for using FinSafe. Goodbye!");
                    running = false;
                    break;

                default:
                    System.out.println("[ERROR] Invalid choice. Select 1-4.\n");
            }
        }

        scanner.close();
    }

    private static void printMenu() {
        System.out.println("-------- FinSafe Menu --------");
        System.out.println("  1. Deposit");
        System.out.println("  2. Withdraw");
        System.out.println("  3. View Mini Statement");
        System.out.println("  4. Exit");
        System.out.println("------------------------------");
    }
}
