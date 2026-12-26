using System;
using Practice_Common;

namespace Practice_avg
{
    public class AverageBetweenLimits
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();
            int size = reader.ReadInt();

            if (size < 0)
            {
                Console.WriteLine("Invalid array size");
                return;
            }

            int[] numbers = new int[size];

            for (int i = 0; i < size; i++)
            {
                numbers[i] = reader.ReadInt();
            }

            int lowerValue = reader.ReadInt();
            int upperValue = reader.ReadInt();

            int lowerIndex = IndexOf(numbers, lowerValue);
            int upperIndex = IndexOf(numbers, upperValue);

            if (lowerIndex < 0 || upperIndex < 0)
            {
                Console.WriteLine("Index not found");
                return;
            }

            // The limits identify positions in the array; average only the
            // elements strictly between those positions.
            int start = Math.Min(lowerIndex, upperIndex) + 1;
            int end = Math.Max(lowerIndex, upperIndex);

            if (start >= end)
            {
                Console.WriteLine("No elements between limits");
                return;
            }

            long sum = 0;
            int count = 0;

            for (int i = start; i < end; i++)
            {
                sum += numbers[i];
                count++;
            }

            // Preserve the original exercise's integer-average output.
            Console.WriteLine(sum / count);
        }

        public static int IndexOf(int[] numbers, int target)
        {
            if (numbers == null)
            {
                return -1;
            }

            for (int i = 0; i < numbers.Length; i++)
            {
                if (numbers[i] == target)
                {
                    return i;
                }
            }

            return -1;
        }
    }
}