using System;

namespace Practice_IndexNumber_Calculate
{
    public class IndexNumber_Calculate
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

            int index = input.IndexOf(target[0]);
            Console.WriteLine(index >= 0 ? index.ToString() : "NA");
        }

        public static int FindIndex(string input, char target)
        {
            return input == null ? -1 : input.IndexOf(target);
        }
    }
}