using System;
using System.Text;

namespace Practice_CharRepeat
{
    // Example: aabbbcc -> a2b3c2
    public class CharRepeat
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(CompressRuns(input));
        }

        public static string CompressRuns(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            StringBuilder result = new StringBuilder();
            char current = input[0];
            int count = 1;

            for (int i = 1; i < input.Length; i++)
            {
                if (input[i] == current)
                {
                    count++;
                }
                else
                {
                    result.Append(current);
                    result.Append(count);
                    current = input[i];
                    count = 1;
                }
            }

            result.Append(current);
            result.Append(count);
            return result.ToString();
        }
    }
}