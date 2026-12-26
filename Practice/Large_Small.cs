using System;
using Practice_Common;

namespace Practice_Large_Small
{
    public class Large_Small
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.Write("Enter the number of integers: ");
            int count = reader.ReadInt();

            if (count <= 0)
            {
                Console.WriteLine("No integers entered");
                return;
            }

            int smallest = int.MaxValue;
            int largest = int.MinValue;

            for (int i = 0; i < count; i++)
            {
                Console.Write("Enter integer " + (i + 1) + ": ");
                int value = reader.ReadInt();

                if (value < smallest)
                {
                    smallest = value;
                }

                if (value > largest)
                {
                    largest = value;
                }
            }

            Console.WriteLine("Smallest integer: " + smallest);
            Console.WriteLine("Largest integer: " + largest);
        }
    }
}