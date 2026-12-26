using System;
using System.Globalization;
using System.Text;

namespace Practice_Fibonacci
{
    public class Fibonacci
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;

            if (!int.TryParse(
                input.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out int limit))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            if (limit < 0)
            {
                Console.WriteLine();
                return;
            }

            StringBuilder result = new StringBuilder();
            long previous = 0;
            long current = 1;

            while (previous <= limit)
            {
                if (result.Length > 0)
                {
                    result.Append(' ');
                }

                result.Append(previous);

                long next = previous + current;
                previous = current;
                current = next;
            }

            Console.WriteLine(result.ToString());
        }
    }
}