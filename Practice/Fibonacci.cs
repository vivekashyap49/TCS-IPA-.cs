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

            // The question explicitly requires a for loop. Use long values
            // so the next Fibonacci term cannot overflow before the limit check.
            for (long previous = 0, current = 1; previous <= limit;)
            {
                if (result.Length > 0)
                {
                    result.Append(' ');
                }

                result.Append(previous.ToString(CultureInfo.InvariantCulture));

                long next = previous + current;
                previous = current;
                current = next;
            }

            Console.WriteLine(result.ToString());
        }
    }
}
