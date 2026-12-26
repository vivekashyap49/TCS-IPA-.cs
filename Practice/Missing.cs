using System;
using System.Collections.Generic;
using Practice_Common;

namespace Practice_Missing
{
    public class Missing
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();
            int[] numbers = new int[8];

            for (int i = 0; i < numbers.Length; i++)
            {
                numbers[i] = reader.ReadInt();
            }

            Array.Sort(numbers);
            List<int> missing = new List<int>();

            for (int i = 0; i < numbers.Length - 1; i++)
            {
                long candidate = (long)numbers[i] + 1;

                while (candidate < numbers[i + 1])
                {
                    missing.Add((int)candidate);
                    candidate++;
                }
            }

            Console.WriteLine(string.Join(" ", missing));
        }
    }
}