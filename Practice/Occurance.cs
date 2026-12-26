using System;
using System.Collections.Generic;

namespace Practice_Occurance
{
    public class Occurance
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Dictionary<char, int> counts = new Dictionary<char, int>();
            List<char> firstAppearanceOrder = new List<char>();

            foreach (char character in input)
            {
                if (char.IsWhiteSpace(character))
                {
                    continue;
                }

                if (!counts.ContainsKey(character))
                {
                    counts[character] = 0;
                    firstAppearanceOrder.Add(character);
                }

                counts[character]++;
            }

            foreach (char character in firstAppearanceOrder)
            {
                Console.WriteLine(character + ": " + counts[character]);
            }
        }
    }
}