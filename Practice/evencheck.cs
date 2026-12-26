using System;

namespace Practice_evencheck
{
    public class EvenCheck
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;

            if (!TryCountEvenDigits(input, out int evenDigitCount))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            Console.WriteLine(evenDigitCount >= 3 ? "True" : "False");
        }

        public static bool TryCountEvenDigits(string input, out int count)
        {
            count = 0;

            if (input == null)
            {
                return false;
            }

            string value = input.Trim();
            if (value.Length == 0)
            {
                return false;
            }

            int firstDigitIndex =
                value[0] == '-' || value[0] == '+' ? 1 : 0;

            // A sign is valid only once, at the beginning, and must be
            // followed by at least one digit.
            if (firstDigitIndex == value.Length)
            {
                return false;
            }

            for (int i = firstDigitIndex; i < value.Length; i++)
            {
                char character = value[i];

                if (character < '0' || character > '9')
                {
                    return false;
                }

                if ((character - '0') % 2 == 0)
                {
                    count++;
                }
            }

            return true;
        }
    }
}