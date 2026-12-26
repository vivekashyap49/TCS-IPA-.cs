using System;
using System.Globalization;

namespace Practice_Sum_Upto_n
{
    public class Sum_Upto_n
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? "0";

            if (!long.TryParse(
                input.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out long n))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            if (n <= 0)
            {
                Console.WriteLine(0);
                return;
            }

            // n is read as long; the result for long-sized inputs may still
            // overflow, so use checked arithmetic and report it clearly.
            try
            {
                long sum = checked(n * checked(n + 1) / 2);
                Console.WriteLine(sum);
            }
            catch (OverflowException)
            {
                Console.WriteLine("Result is too large");
            }
        }
    }
}