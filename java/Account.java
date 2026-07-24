import java.util.ArrayList;
import java.util.List;

public class Account {

    // Encapsulation: private fields
    private String accountHolder;
    private double balance;
    private List<String> transactionHistory;

    private static final int MAX_HISTORY = 5;

    // Constructor
    public Account(String accountHolder, double initialBalance) {
        this.accountHolder = accountHolder;
        this.balance = initialBalance;
        this.transactionHistory = new ArrayList<>();
    }

    // Getters
    public String getAccountHolder() {
        return accountHolder;
    }

    public double getBalance() {
        return balance;
    }

    // Core method: process a SPEND/WITHDRAW transaction
    public void processTransaction(double amount)
            throws InSufficientFundsException {

        // Validation 1: negative amount
        if (amount <= 0) {
            throw new IllegalArgumentException(
                    "Transaction amount must be positive. Received: " + amount);
        }

        // Validation 2: overdraft check
        if (amount > balance) {
            double shortfall = amount - balance;
            throw new InSufficientFundsException(shortfall);
        }

        // Valid transaction
        balance -= amount;
        addToHistory(String.format("DEBIT   Rs. %.2f  |  Balance: Rs. %.2f",
                amount, balance));

        System.out.printf("Transaction successful! Rs. %.2f debited.%n", amount);
    }

    // Deposit method
    public void deposit(double amount) {

        if (amount <= 0) {
            throw new IllegalArgumentException(
                    "Deposit amount must be positive. Received: " + amount);
        }

        balance += amount;
        addToHistory(String.format("CREDIT  Rs. %.2f  |  Balance: Rs. %.2f",
                amount, balance));

        System.out.printf("Deposit successful! Rs. %.2f credited.%n", amount);
    }

    // Keep only last 5 transactions
    private void addToHistory(String record) {
        if (transactionHistory.size() == MAX_HISTORY) {
            transactionHistory.remove(0); // remove oldest
        }
        transactionHistory.add(record);
    }

    // Mini statement printer
    public void printMiniStatement() {
        System.out.println("\n========== MINI STATEMENT ==========");
        System.out.println("Account Holder : " + accountHolder);
        System.out.printf("Current Balance: Rs. %.2f%n", balance);
        System.out.println("-------------------------------------");

        if (transactionHistory.isEmpty()) {
            System.out.println("  No transactions found.");
        } else {
            System.out.println("  Last " + transactionHistory.size()
                    + " Transaction(s):");
            for (int i = transactionHistory.size() - 1; i >= 0; i--) {
                System.out.println("  " + (transactionHistory.size() - i)
                        + ". " + transactionHistory.get(i));
            }
        }
        System.out.println("=====================================\n");
    }
}