using System;

namespace Practice_Sum_Prime_Digits
{
    public class Sum_Prime_Digits
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            long sum = 0;

            foreach (char character in input)
            {
                if (character < '0' || character > '9')
                {
                    continue;
                }

                int digit = character - '0';

                if (IsPrimeDigit(digit))
                {
                    sum += digit;
                }
            }

            if (sum > 0)
            {
                Console.WriteLine("Sum of the prime digits: " + sum);
            }
            else
            {
                Console.WriteLine("No prime digits found");
            }
        }

        public static bool IsPrimeDigit(int digit)
        {
            return digit == 2 || digit == 3 ||
                   digit == 5 || digit == 7;
        }
    }
}