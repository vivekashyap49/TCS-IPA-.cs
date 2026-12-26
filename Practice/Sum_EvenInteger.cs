using System;
using Practice_Common;

namespace Practice_Sum_EvenInteger
{
    public class Sum_EvenInteger
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.Write("Enter size of Array: ");
            int size = reader.ReadInt();

            if (size < 0)
            {
                Console.WriteLine("Invalid array size");
                return;
            }

            int[] numbers = new int[size];

            Console.WriteLine("Create an array:");
            for (int i = 0; i < numbers.Length; i++)
            {
                numbers[i] = reader.ReadInt();
            }

            Console.WriteLine("The array is: [" + string.Join(", ", numbers) + "]");
            Console.WriteLine(
                "Sum of even numbers in the array: " + SumOfEven(numbers));
        }

        public static long SumOfEven(int[] numbers)
        {
            if (numbers == null)
            {
                return 0;
            }

            long sum = 0;

            foreach (int number in numbers)
            {
                if (number % 2 == 0)
                {
                    sum += number;
                }
            }

            return sum;
        }
    }
}