using System;

namespace Practice_MaximumAscii
{
    /// <summary>
    /// Returns the character with the greatest UTF-16 code-unit value.
    /// For ordinary ASCII input, this is the maximum ASCII character.
    /// </summary>
    public class MaximumAscii
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            char? maximum = FindMaximumCharacter(input);

            Console.WriteLine(maximum.HasValue ? maximum.Value.ToString() : "NA");
        }

        public static char? FindMaximumCharacter(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return null;
            }

            char maximum = input[0];

            for (int i = 1; i < input.Length; i++)
            {
                if (input[i] > maximum)
                {
                    maximum = input[i];
                }
            }

            return maximum;
        }
    }
}