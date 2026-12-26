using System;
using System.Linq;
using Practice_Common;

namespace Practice_MaximumPrimeInDiagMatrix
{
    public class MaximumPrimeInDiagMatrix
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.Write("Enter number of row/column :");
            int size = reader.ReadInt();

            if (size <= 0)
            {
                Console.WriteLine("[]");
                Console.WriteLine("[]");
                Console.WriteLine("[]");
                Console.WriteLine("The maximum prime : 0");
                return;
            }

            int[,] matrix = new int[size, size];

            for (int row = 0; row < size; row++)
            {
                for (int column = 0; column < size; column++)
                {
                    matrix[row, column] = reader.ReadInt();
                }
            }

            int[] primaryDiagonal = new int[size];
            int[] secondaryDiagonal = new int[size];

            for (int i = 0; i < size; i++)
            {
                primaryDiagonal[i] = matrix[i, i];
                secondaryDiagonal[i] = matrix[i, size - 1 - i];
            }

            int[] combined = primaryDiagonal
                .Concat(secondaryDiagonal)
                .ToArray();

            int[] primes = combined.Where(IsPrime).ToArray();

            Console.WriteLine(FormatArray(secondaryDiagonal));
            Console.WriteLine(FormatArray(combined));
            Console.WriteLine(FormatArray(primes));
            Console.WriteLine(
                "The maximum prime : " +
                (primes.Length == 0 ? 0 : primes.Max()));
        }

        public static bool IsPrime(int number)
        {
            if (number < 2)
            {
                return false;
            }

            for (int divisor = 2; divisor <= number / divisor; divisor++)
            {
                if (number % divisor == 0)
                {
                    return false;
                }
            }

            return true;
        }

        private static string FormatArray(int[] values)
        {
            return "[" + string.Join(", ", values) + "]";
        }
    }
}