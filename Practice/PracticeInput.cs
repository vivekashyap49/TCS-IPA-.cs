using System;
using System.Collections.Generic;
using System.Globalization;

namespace Practice_Common
{
    /// <summary>
    /// Reads whitespace-separated tokens without assuming one token per line.
    /// </summary>
    public sealed class TokenReader
    {
        private readonly Queue<string> tokens = new Queue<string>();

        public string ReadToken()
        {
            while (tokens.Count == 0)
            {
                string line = Console.ReadLine();
                if (line == null)
                {
                    throw new InvalidOperationException("Unexpected end of input.");
                }

                string[] parts = line.Split(
                    (char[])null,
                    StringSplitOptions.RemoveEmptyEntries);

                foreach (string part in parts)
                {
                    tokens.Enqueue(part);
                }
            }

            return tokens.Dequeue();
        }

        public int ReadInt()
        {
            return int.Parse(
                ReadToken(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }
}