using System;
using System.Globalization;

namespace IPA29
{
    public class Calculate_Interest
    {
        public static void Main(string[] args)
        {
            int id = ReadInt();
            double balance = ReadDouble();
            double interestRate = ReadDouble();
            int years = ReadInt();

            Account account = new Account(id, balance, interestRate);
            double result = calculateInterest(account, years);

            Console.WriteLine(result.ToString("F3", CultureInfo.InvariantCulture));
        }

        // Preserves the supplied Java implementation:
        // rate + (rate / 100) * years.
        public static double calculateInterest(Account account, int years)
        {
            if (account == null)
            {
                throw new ArgumentNullException(nameof(account));
            }

            double rate = account.getInterestRate();
            double percentageIncrease = (rate / 100.0) * years;

            return rate + percentageIncrease;
        }

        private static int ReadInt()
        {
            string value = Console.ReadLine();
            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return int.Parse(value, NumberStyles.Integer, CultureInfo.InvariantCulture);
        }

        private static double ReadDouble()
        {
            string value = Console.ReadLine();
            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return double.Parse(value, NumberStyles.Float, CultureInfo.InvariantCulture);
        }
    }

    public class Account
    {
        private int id;
        private double balance;
        private double interestRate;

        public Account(int id, double balance, double interestRate)
        {
            this.id = id;
            this.balance = balance;
            this.interestRate = interestRate;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public double getBalance() { return balance; }
        public void setBalance(double value) { balance = value; }

        public double getInterestRate() { return interestRate; }
        public void setInterestRate(double value) { interestRate = value; }
    }
}