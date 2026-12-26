using System;
using System.Globalization;

namespace Practice_IPA_practice2
{
    public class IPA_practice2
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? "0";

            if (!int.TryParse(
                input.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out int number))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            long value = Math.Abs((long)number);
            int digitSum = 0;

            while (value > 0)
            {
                digitSum += (int)(value % 10);
                value /= 10;
            }

            Console.WriteLine(digitSum % 3 == 0 ? "True" : "False");
        }
    }
}