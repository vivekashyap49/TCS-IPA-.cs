using System;
using System.Globalization;
using System.Numerics;

namespace Practice_Armstrong
{
    public class Armstrong
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;

            if (IsArmstrongNumber(input))
            {
                Console.WriteLine("Yes, the number is an Armstrong number.");
            }
            else
            {
                Console.WriteLine("No, the number is not an Armstrong number.");
            }
        }

        public static bool IsArmstrongNumber(string input)
        {
            if (string.IsNullOrWhiteSpace(input))
            {
                return false;
            }

            string trimmed = input.Trim();

            // Armstrong numbers in this exercise are non-negative integers.
            foreach (char character in trimmed)
            {
                if (character < '0' || character > '9')
                {
                    return false;
                }
            }

            if (!BigInteger.TryParse(
                trimmed,
                NumberStyles.None,
                CultureInfo.InvariantCulture,
                out BigInteger number))
            {
                return false;
            }

            // Normalize leading zeroes before determining the digit count.
            string digits = number.ToString(CultureInfo.InvariantCulture);
            int power = digits.Length;
            BigInteger sum = BigInteger.Zero;

            foreach (char digit in digits)
            {
                sum += BigInteger.Pow(digit - '0', power);
            }

            return sum == number;
        }
    }
}