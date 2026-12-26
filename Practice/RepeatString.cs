using System;
using System.Collections.Generic;
using System.Text;

namespace Practice_RepeatString
{
    public class RepeatString
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            List<string> tokens = SplitIntoRuns(input);

            Console.WriteLine(
                "The array conversion: [" + string.Join(", ", tokens) + "]");

            long repetitionCount = 0;

            for (int i = 0; i < tokens.Count; i++)
            {
                if (tokens[i].Length > 0 && char.IsDigit(tokens[i][0]))
                {
                    repetitionCount += i + 1;
                }
            }

            for (long i = 0; i < repetitionCount; i++)
            {
                Console.Write(input);
            }
        }

        public static List<string> SplitIntoRuns(string input)
        {
            List<string> result = new List<string>();

            if (string.IsNullOrEmpty(input))
            {
                return result;
            }

            StringBuilder current = new StringBuilder();
            int currentType = -1;

            foreach (char character in input)
            {
                if (char.IsWhiteSpace(character))
                {
                    AddCurrentRun(result, current);
                    currentType = -1;
                    continue;
                }

                int type = char.IsLetter(character)
                    ? 0
                    : char.IsDigit(character) ? 1 : 2;

                if (current.Length > 0 && type != currentType)
                {
                    AddCurrentRun(result, current);
                }

                currentType = type;
                current.Append(character);
            }

            AddCurrentRun(result, current);
            return result;
        }

        private static void AddCurrentRun(List<string> result, StringBuilder current)
        {
            if (current.Length > 0)
            {
                result.Add(current.ToString());
                current.Clear();
            }
        }
    }
}