using System;
using System.Text;

namespace Practice_RemoveLetter
{
    public class RemoveLetter
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string target = Console.ReadLine() ?? string.Empty;

            if (target.Length == 0)
            {
                Console.WriteLine(input);
                return;
            }

            Console.WriteLine(RemoveCharacter(input, target[0]));
        }

        public static string RemoveCharacter(string input, char target)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            StringBuilder result = new StringBuilder();

            foreach (char character in input)
            {
                if (character != target)
                {
                    result.Append(character);
                }
            }

            return result.ToString();
        }
    }
}