using System;

namespace Practice_practice2
{
    public class practice2
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int stars = 0;
            int hashes = 0;

            foreach (char character in input)
            {
                if (character == '*')
                {
                    stars++;
                }
                else if (character == '#')
                {
                    hashes++;
                }
            }

            Console.WriteLine(stars - hashes);
        }

        public static int Difference(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return 0;
            }

            int difference = 0;

            foreach (char character in input)
            {
                if (character == '*')
                {
                    difference++;
                }
                else if (character == '#')
                {
                    difference--;
                }
            }

            return difference;
        }
    }
}