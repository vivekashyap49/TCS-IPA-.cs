using System;

namespace Practice_charCount
{
    public class charCount
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string target = Console.ReadLine() ?? string.Empty;

            if (target.Length == 0)
            {
                Console.WriteLine("NA");
                return;
            }

            int count = CountOccurrences(input, target[0]);
            Console.WriteLine(count > 0 ? count.ToString() : "NA");
        }

        public static int CountOccurrences(string input, char target)
        {
            if (string.IsNullOrEmpty(input))
            {
                return 0;
            }

            int count = 0;

            foreach (char character in input)
            {
                if (character == target)
                {
                    count++;
                }
            }

            return count;
        }
    }
}