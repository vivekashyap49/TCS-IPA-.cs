using System;
using System.Globalization;

namespace Practice_PerfectSquareOrNot
{
    public class PerfectSquareOrNot
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;

            if (!int.TryParse(
                input.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out int number))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            Console.WriteLine(
                IsPerfectSquare(number)
                    ? "Perfect Square"
                    : "Not a perfect square");
        }

        public static bool IsPerfectSquare(int number)
        {
            if (number < 0)
            {
                return false;
            }

            long root = (long)Math.Sqrt(number);

            // Correct for floating-point rounding at integer boundaries.
            while (root * root > number)
            {
                root--;
            }

            while ((root + 1) * (root + 1) <= number)
            {
                root++;
            }

            return root * root == number;
        }
    }
}