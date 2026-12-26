using System;
using System.Globalization;

namespace IPA50
{
    public class Answer
    {
        public static void Main(string[] args)
        {
            BankAccount fromAccount = new BankAccount(
                ReadRequiredLine(),
                ReadRequiredLine(),
                ReadDouble());

            BankAccount toAccount = new BankAccount(
                ReadRequiredLine(),
                ReadRequiredLine(),
                ReadDouble());

            double amount = ReadDouble();
            string transactionCode = ReadRequiredLine();

            Console.WriteLine("Before Transfer:");
            PrintAccount(1, fromAccount);
            PrintAccount(2, toAccount);

            try
            {
                Transaction transaction = BankUtils.transferFunds(
                    fromAccount,
                    toAccount,
                    amount,
                    transactionCode);

                Console.WriteLine();
                Console.WriteLine("After Transfer:");
                PrintAccount(1, fromAccount);
                PrintAccount(2, toAccount);

                Console.WriteLine();
                Console.WriteLine("Transaction Details:");
                Console.WriteLine("Transaction Code: " + transaction.getTransactionCode());
                Console.WriteLine("Amount Transferred: " + FormatAmount(transaction.getAmount()));
                Console.WriteLine("Timestamp: " + transaction.getTimestamp());
            }
            catch (InsufficientBalanceException exception)
            {
                Console.WriteLine(exception.Message);
            }
            catch (ArgumentException exception)
            {
                Console.WriteLine(exception.Message);
            }
        }

        private static void PrintAccount(int accountNumber, BankAccount account)
        {
            Console.WriteLine(
                "Account " + accountNumber + ": " +
                account.getAccountHolderName() + " - " +
                account.getAccountNumber() + " - " +
                FormatAmount(account.getBalance()));
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value;
        }

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }

        private static string FormatAmount(double amount)
        {
            return amount.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public static class BankUtils
    {
        // A transfer is successful when the source balance is at least the
        // requested amount. Account balances are updated only after validation.
        public static Transaction transferFunds(
            BankAccount fromAccount,
            BankAccount toAccount,
            double amount,
            string transactionCode)
        {
            if (fromAccount == null)
            {
                throw new ArgumentNullException(nameof(fromAccount));
            }

            if (toAccount == null)
            {
                throw new ArgumentNullException(nameof(toAccount));
            }

            if (string.IsNullOrWhiteSpace(transactionCode))
            {
                throw new ArgumentException(
                    "Transaction code cannot be empty.",
                    nameof(transactionCode));
            }

            if (double.IsNaN(amount) ||
                double.IsInfinity(amount) ||
                amount <= 0)
            {
                throw new ArgumentException(
                    "Transfer amount must be positive.",
                    nameof(amount));
            }

            if (fromAccount.getBalance() < amount)
            {
                throw new InsufficientBalanceException(
                    "Insufficient Balance in Account 1");
            }

            fromAccount.setBalance(fromAccount.getBalance() - amount);
            toAccount.setBalance(toAccount.getBalance() + amount);

            string timestamp = DateTime.Now.ToString(
                "yyyy-MM-dd HH:mm:ss",
                CultureInfo.InvariantCulture);

            return new Transaction(transactionCode, amount, timestamp);
        }
    }

    public class BankAccount
    {
        private string accountNumber;
        private string accountHolderName;
        private double balance;

        public BankAccount(
            string accountNumber,
            string accountHolderName,
            double balance)
        {
            this.accountNumber = accountNumber;
            this.accountHolderName = accountHolderName;
            this.balance = balance;
        }

        public string getAccountNumber()
        {
            return accountNumber;
        }

        public void setAccountNumber(string accountNumber)
        {
            this.accountNumber = accountNumber;
        }

        public string getAccountHolderName()
        {
            return accountHolderName;
        }

        public void setAccountHolderName(string accountHolderName)
        {
            this.accountHolderName = accountHolderName;
        }

        public double getBalance()
        {
            return balance;
        }

        public void setBalance(double balance)
        {
            this.balance = balance;
        }
    }

    public class Transaction
    {
        private string transactionCode;
        private double amount;
        private string timestamp;

        public Transaction(
            string transactionCode,
            double amount,
            string timestamp)
        {
            this.transactionCode = transactionCode;
            this.amount = amount;
            this.timestamp = timestamp;
        }

        public string getTransactionCode()
        {
            return transactionCode;
        }

        public double getAmount()
        {
            return amount;
        }

        public string getTimestamp()
        {
            return timestamp;
        }
    }

    public class InsufficientBalanceException : Exception
    {
        public InsufficientBalanceException(string message)
            : base(message)
        {
        }
    }
}
