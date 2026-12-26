using System;

namespace Practice_CountPrime
{
    public class CountPrime
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int count = 0;

            foreach (char character in input)
            {
                if (character >= '0' && character <= '9' &&
                    isPrime(character - '0'))
                {
                    count++;
                }
            }

            Console.WriteLine(count);
        }

        public static bool isPrime(int number)
        {
            // The only prime digits in base 10 are 2, 3, 5 and 7.
            return number == 2 || number == 3 ||
                   number == 5 || number == 7;
        }
    }
}