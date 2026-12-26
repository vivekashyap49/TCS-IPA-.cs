using System;
using System.Globalization;

namespace Practice_Sum_Upto_n
{
    public class Sum_Upto_n
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? "0";

            if (!int.TryParse(
                input.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out int n))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            // The original exercise explicitly asks for a for-loop solution.
            // A long accumulator prevents overflow for every positive Int32 n.
            long sum = 0;

            for (long number = 1; number <= n; number++)
            {
                sum = checked(sum + number);
            }

            Console.WriteLine(sum);
        }
    }
}