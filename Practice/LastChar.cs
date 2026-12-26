using System;
using System.Text;

namespace Practice_LastChar
{
    public class LastChar
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            StringBuilder result = new StringBuilder();

            foreach (string word in words)
            {
                for (int i = word.Length - 1; i >= 0; i--)
                {
                    if (char.IsLetter(word[i]))
                    {
                        result.Append(word[i]);
                        break;
                    }
                }
            }

            Console.WriteLine(result.ToString());
        }
    }
}