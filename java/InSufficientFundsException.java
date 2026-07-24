// Custom checked exception for overdraft scenarios
public class InSufficientFundsException extends Exception {

    private double shortfall;

    public InSufficientFundsException(double shortfall) {
        super(String.format(
            "Insufficient funds! You are short by Rs. %.2f", shortfall));
        this.shortfall = shortfall;
    }

    public double getShortfall() {
        return shortfall;
    }
}