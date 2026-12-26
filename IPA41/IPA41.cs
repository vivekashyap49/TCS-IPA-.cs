using System;
using System.Globalization;

namespace IPA41
{
    public class Solution
    {
        private const int AccountCount = 3;
        private const double InsufficientBalance = -1;
        private const double AccountNotFound = -2;
        private const double DepositAccountNotFound = -1;

        public static void Main(string[] args)
        {
            BankAccount[] accounts = new BankAccount[AccountCount];

            for (int i = 0; i < accounts.Length; i++)
            {
                int accountNumber = ReadInt();
                string accountHolderName = ReadRequiredLine();
                double balance = ReadDouble();

                accounts[i] = new BankAccount(
                    accountNumber,
                    accountHolderName,
                    balance);
            }

            int withdrawalAccountNumber = ReadInt();
            double withdrawalResult = Withdraw(
                accounts,
                withdrawalAccountNumber);

            int depositAccountNumber = ReadInt();
            double depositResult = Deposit(
                accounts,
                depositAccountNumber);

            if (withdrawalResult == AccountNotFound)
            {
                Console.WriteLine("Sorry - Account not found");
            }
            else if (withdrawalResult == InsufficientBalance)
            {
                Console.WriteLine("Sorry - Insufficient balance");
            }
            else if (withdrawalResult >= 0)
            {
                // A zero balance is a valid successful withdrawal result.
                Console.WriteLine(FormatAmount(withdrawalResult));
            }

            if (depositResult == DepositAccountNotFound)
            {
                Console.WriteLine("Sorry - Account not found");
            }
            else
            {
                Console.WriteLine(FormatAmount(depositResult));
            }
        }

        // The withdrawal amount is read from the next input line.
        // Returns -2 when the account is missing and -1 when funds are insufficient.
        public static double Withdraw(
            BankAccount[] accounts,
            int accountNumber)
        {
            // Read the amount before searching so the input stream remains aligned
            // even when the requested account does not exist.
            double amount = ReadDouble();

            if (accounts == null)
            {
                return AccountNotFound;
            }

            foreach (BankAccount account in accounts)
            {
                if (account == null ||
                    account.getAccountNumber() != accountNumber)
                {
                    continue;
                }

                if (account.getBalance() < amount)
                {
                    return InsufficientBalance;
                }

                double updatedBalance = account.getBalance() - amount;
                account.setBalance(updatedBalance);

                return updatedBalance;
            }

            return AccountNotFound;
        }

        // The deposit amount is read from the next input line.
        // Returns -1 when the requested account does not exist.
        public static double Deposit(
            BankAccount[] accounts,
            int accountNumber)
        {
            // Consume the amount even when no matching account exists.
            double amount = ReadDouble();

            if (accounts == null)
            {
                return DepositAccountNotFound;
            }

            foreach (BankAccount account in accounts)
            {
                if (account == null ||
                    account.getAccountNumber() != accountNumber)
                {
                    continue;
                }

                double updatedBalance = account.getBalance() + amount;
                account.setBalance(updatedBalance);

                return updatedBalance;
            }

            return DepositAccountNotFound;
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException(
                    "Unexpected end of input.");
            }

            return value;
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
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
            // Keep at least one decimal place, matching the Java sample output.
            return amount.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public class BankAccount
    {
        private int accountNumber;
        private string accountHolderName;
        private double balance;

        public BankAccount(
            int accountNumber,
            string accountHolderName,
            double balance)
        {
            this.accountNumber = accountNumber;
            this.accountHolderName = accountHolderName;
            this.balance = balance;
        }

        public int getAccountNumber()
        {
            return accountNumber;
        }

        public void setAccountNumber(int accountNumber)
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
}
