using System;
using System.Collections.Generic;
using System.Linq;

namespace Practice_Marge
{
    public class Marge_Two_String
    {
        public static void Main(string[] args)
        {
            string first = Console.ReadLine() ?? string.Empty;
            string second = Console.ReadLine() ?? string.Empty;

            IEnumerable<string> parts = SplitAndTrim(first)
                .Concat(SplitAndTrim(second));

            Console.WriteLine(string.Join(", ", parts));
        }

        private static IEnumerable<string> SplitAndTrim(string value)
        {
            return value
                .Split(new[] { ',' }, StringSplitOptions.TrimEntries)
                .Where(part => part.Length > 0);
        }
    }
}