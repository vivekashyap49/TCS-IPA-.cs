using System;
using System.Globalization;
using System.Text;

namespace Practice_RepeatedNumber
{
    // Decode letter-count pairs: a2b3c1 -> aabbbc.
    public class RepeatedNumber
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;

            if (!TryDecode(input, out string decoded))
            {
                Console.WriteLine("Invalid input");
                return;
            }

            Console.WriteLine(decoded);
        }

        public static bool TryDecode(string input, out string decoded)
        {
            decoded = string.Empty;

            if (string.IsNullOrEmpty(input))
            {
                return true;
            }

            StringBuilder result = new StringBuilder();

            for (int i = 0; i < input.Length; i++)
            {
                char character = input[i];

                if (!char.IsLetter(character))
                {
                    return false;
                }

                int start = i + 1;
                int end = start;

                while (end < input.Length && input[end] >= '0' && input[end] <= '9')
                {
                    end++;
                }

                if (end == start)
                {
                    result.Append(character);
                    continue;
                }

                string countText = input.Substring(start, end - start);
                if (!int.TryParse(
                    countText,
                    NumberStyles.None,
                    CultureInfo.InvariantCulture,
                    out int count) ||
                    count < 0)
                {
                    return false;
                }

                // Guard against unreasonable allocations from malformed input.
                if (count > 1000000 - result.Length)
                {
                    return false;
                }

                result.Append(character, count);
                i = end - 1;
            }

            decoded = result.ToString();
            return true;
        }
    }
}