using System;
using System.Globalization;

namespace Practice_RepeatedSum_Digit
{
    public class RepeatedSum_Digit
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? "0";

            if (!long.TryParse(
                input.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out long number))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            Console.WriteLine(Sum(number));
        }

        public static int Sum(long number)
        {
            // Convert without Math.Abs so long.MinValue is also supported.
            ulong value = number < 0
                ? (ulong)(-(number + 1)) + 1UL
                : (ulong)number;

            while (value >= 10)
            {
                ulong digitSum = 0;

                while (value > 0)
                {
                    digitSum += value % 10;
                    value /= 10;
                }

                value = digitSum;
            }

            return (int)value;
        }
    }
}