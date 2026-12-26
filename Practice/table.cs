using System;
using Practice_Common;

namespace Practice_table
{
    public class MultiplicationTable
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();
            int number = reader.ReadInt();
            int limit = reader.ReadInt();

            if (limit <= 0)
            {
                return;
            }

            for (int multiplier = 1; multiplier <= limit; multiplier++)
            {
                long product = (long)number * multiplier;
                Console.WriteLine(
                    number + " x " + multiplier + " = " + product);
            }
        }
    }
}