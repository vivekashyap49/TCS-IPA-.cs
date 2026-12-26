using System;
using System.Text;

namespace Practice_FirstLetterOfEachWord
{
    public class FirstLetterOfEachWord
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(GetInitials(input));
        }

        public static string GetInitials(string input)
        {
            if (string.IsNullOrWhiteSpace(input))
            {
                return string.Empty;
            }

            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            StringBuilder initials = new StringBuilder();

            foreach (string word in words)
            {
                initials.Append(word[0]);
            }

            return initials.ToString();
        }
    }
}