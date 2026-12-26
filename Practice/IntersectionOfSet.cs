using System;
using System.Collections.Generic;
using Practice_Common;

namespace Practice_IntersectionOfSet
{
    // Prints the set intersection once per distinct value, in set1 order.
    public class IntersectionOfSet
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();
            int[] set1 = new int[4];
            int[] set2 = new int[5];

            Console.WriteLine("Set 1 :");
            for (int i = 0; i < set1.Length; i++)
            {
                Console.Write((i + 1) + " : ");
                set1[i] = reader.ReadInt();
            }

            Console.WriteLine("Set 2 :");
            for (int i = 0; i < set2.Length; i++)
            {
                Console.Write((i + 1) + " : ");
                set2[i] = reader.ReadInt();
            }

            HashSet<int> secondSet = new HashSet<int>(set2);
            HashSet<int> added = new HashSet<int>();
            List<int> intersection = new List<int>();

            foreach (int value in set1)
            {
                if (secondSet.Contains(value) && added.Add(value))
                {
                    intersection.Add(value);
                }
            }

            Console.WriteLine(
                "The intersection of the two sets : [" +
                string.Join(", ", intersection) + "]");
        }
    }
}