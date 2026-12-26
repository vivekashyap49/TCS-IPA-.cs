using System;
using Practice_Common;

namespace Practice_SumEven
{
    public class SumEven
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();
            long sum = 0;

            // The exercise supplies five integers; TokenReader supports
            // either one value per line or all values on a single line.
            for (int i = 0; i < 5; i++)
            {
                int number = reader.ReadInt();

                if (number % 2 == 0)
                {
                    sum += number;
                }
            }

            Console.WriteLine("Sum of even numbers: " + sum);
        }
    }
}