using System;
using Practice_Common;

namespace Practice_MaxPrimeDiaMatrix
{
    public class MaxPrimeDiaMatrix
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.WriteLine("Enter number of rows : ");
            int rows = reader.ReadInt();

            Console.WriteLine("Enter number of columns : ");
            int columns = reader.ReadInt();

            if (rows <= 0 || columns <= 0)
            {
                Console.WriteLine("Max Prime : 0");
                return;
            }

            int[,] matrix = new int[rows, columns];

            for (int row = 0; row < rows; row++)
            {
                for (int column = 0; column < columns; column++)
                {
                    matrix[row, column] = reader.ReadInt();
                }
            }

            int maximumPrime = 0;
            int diagonalLength = Math.Min(rows, columns);

            for (int i = 0; i < diagonalLength; i++)
            {
                int primary = matrix[i, i];
                int secondary = matrix[i, columns - 1 - i];

                if (IsPrime(primary))
                {
                    maximumPrime = Math.Max(maximumPrime, primary);
                }

                if (IsPrime(secondary))
                {
                    maximumPrime = Math.Max(maximumPrime, secondary);
                }
            }

            Console.WriteLine("Max Prime : " + maximumPrime);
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
    }
}