using System;

namespace Practice_evencheck
{
    public class EvenCheck
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int evenDigitCount = 0;

            foreach (char character in input.Trim())
            {
                if (character == '-' || character == '+')
                {
                    continue;
                }

                if (character < '0' || character > '9')
                {
                    Console.WriteLine("Invalid number");
                    return;
                }

                int digit = character - '0';

                if (digit % 2 == 0)
                {
                    evenDigitCount++;
                }
            }

            Console.WriteLine(evenDigitCount >= 3 ? "True" : "False");
        }

        public static int CountEvenDigits(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return 0;
            }

            int count = 0;

            foreach (char character in input)
            {
                if (character >= '0' && character <= '9' &&
                    (character - '0') % 2 == 0)
                {
                    count++;
                }
            }

            return count;
        }
    }
}