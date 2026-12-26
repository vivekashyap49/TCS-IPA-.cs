using System;
using System.Globalization;

namespace Practice_SumEven
{
    public class SumEven
    {
        public static void Main(string[] args)
        {
            long sum = 0;

            for (int i = 0; i < 5; i++)
            {
                string input = Console.ReadLine() ?? string.Empty;

                if (!int.TryParse(input.Trim(), NumberStyles.Integer,
                    CultureInfo.InvariantCulture, out int number))
                {
                    Console.WriteLine("Invalid number");
                    return;
                }

                if (number % 2 == 0)
                {
                    sum += number;
                }
            }

            Console.WriteLine("Sum of even numbers: " + sum);
        }
    }
}