using System;

namespace Practice_SumOfEvenDigit
{
    public class SumOfEvenDigit
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            long sum = 0;

            foreach (char character in input)
            {
                if (character >= '0' && character <= '9')
                {
                    int digit = character - '0';

                    if (digit % 2 == 0)
                    {
                        sum += digit;
                    }
                }
            }

            Console.WriteLine("The sum of even digit : " + sum);
        }
    }
}