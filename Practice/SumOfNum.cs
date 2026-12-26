using System;
using System.Globalization;
using System.Numerics;

namespace Practice_SumOfNum
{
    // Sum every contiguous integer found in the input string.
    // Example: 123Arijit1998Arijit10 -> 123 + 1998 + 10 = 2131.
    public class SumOfNum
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            BigInteger sum = BigInteger.Zero;
            BigInteger currentNumber = BigInteger.Zero;
            bool readingNumber = false;

            foreach (char character in input)
            {
                if (character >= '0' && character <= '9')
                {
                    currentNumber = currentNumber * 10 + (character - '0');
                    readingNumber = true;
                }
                else if (readingNumber)
                {
                    sum += currentNumber;
                    currentNumber = BigInteger.Zero;
                    readingNumber = false;
                }
            }

            if (readingNumber)
            {
                sum += currentNumber;
            }

            Console.WriteLine(sum.ToString(CultureInfo.InvariantCulture));
        }
    }
}