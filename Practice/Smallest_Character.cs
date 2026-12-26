using System;

namespace Practice_Smallest_Character
{
    public class Smallest_Character
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            char? minimum = FindMinimumCharacter(input);

            Console.WriteLine(minimum.HasValue ? minimum.Value.ToString() : "NA");
        }

        public static char? FindMinimumCharacter(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return null;
            }

            char minimum = input[0];

            // One pass is sufficient; a nested loop is unnecessary.
            for (int i = 1; i < input.Length; i++)
            {
                if (input[i] < minimum)
                {
                    minimum = input[i];
                }
            }

            return minimum;
        }
    }
}