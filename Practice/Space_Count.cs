using System;

namespace Practice_Space_Count
{
    public class Space_Count
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int spaceCount = 0;

            // The source exercise counts literal spaces, not tabs.
            foreach (char character in input)
            {
                if (character == ' ')
                {
                    spaceCount++;
                }
            }

            Console.WriteLine("Number of space : " + spaceCount);
            Console.WriteLine("Number of character : " + (input.Length - spaceCount));
        }
    }
}