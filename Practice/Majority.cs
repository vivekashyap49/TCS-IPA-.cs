using System;
using System.Collections.Generic;
using Practice_Common;

namespace Practice_Majority
{
    public class Majority
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();
            int size = reader.ReadInt();

            if (size <= 0)
            {
                Console.WriteLine("There are no elements");
                return;
            }

            int[] values = new int[size];
            Dictionary<int, int> frequencies = new Dictionary<int, int>();

            for (int i = 0; i < size; i++)
            {
                values[i] = reader.ReadInt();

                if (frequencies.ContainsKey(values[i]))
                {
                    frequencies[values[i]]++;
                }
                else
                {
                    frequencies[values[i]] = 1;
                }
            }

            // Scan original order so output behaviour remains deterministic.
            foreach (int value in values)
            {
                if (frequencies[value] > size / 2)
                {
                    Console.WriteLine("The element : " + value);
                    return;
                }
            }

            Console.WriteLine("There are no elements");
        }
    }
}