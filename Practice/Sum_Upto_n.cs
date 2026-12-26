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

            // Divide the even factor first. This avoids an intermediate
            // overflow when the final triangular number still fits in long.
            long first = n;
            long second;

            try
            {
                second = checked(n + 1);

                if (first % 2 == 0)
                {
                    first /= 2;
                }
                else
                {
                    second /= 2;
                }

                long sum = checked(first * second);
                Console.WriteLine(sum);
            }
            catch (OverflowException)
            {
                Console.WriteLine("Result is too large");
            }
        }
    }
}