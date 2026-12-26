using System;
using System.Globalization;

namespace Practice_Odd_Reverse
{
    public class Odd_Reverse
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

            if (number % 2 == 0)
            {
                Console.WriteLine("Can't reverse");
                return;
            }

            long remaining = Math.Abs((long)number);
            long reversed = 0;

            while (remaining > 0)
            {
                reversed = reversed * 10 + remaining % 10;
                remaining /= 10;
            }

            if (number < 0)
            {
                reversed = -reversed;
            }

            Console.WriteLine("The reverse of the number : " + reversed);
        }
    }
}