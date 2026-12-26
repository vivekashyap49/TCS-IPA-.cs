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
            long value = Math.Abs(number);

            while (value >= 10)
            {
                long digitSum = 0;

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