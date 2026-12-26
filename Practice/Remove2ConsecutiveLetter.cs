using System;
using System.Text;

namespace Practice_Remove2ConsecutiveLetter
{
    public class Remove2ConsecutiveLetter
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(removeConsecutiveDuplicates(input));
        }

        public static string removeConsecutiveDuplicates(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            StringBuilder result = new StringBuilder();
            result.Append(input[0]);

            for (int i = 1; i < input.Length; i++)
            {
                if (input[i] != input[i - 1])
                {
                    result.Append(input[i]);
                }
            }

            return result.ToString();
        }
    }
}