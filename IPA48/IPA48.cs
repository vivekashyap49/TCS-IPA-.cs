using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA48
{
    public class IPA48
    {
        public static void Main(string[] args)
        {
            int scoreCount = ReadInt();

            if (scoreCount < 0)
            {
                throw new ArgumentOutOfRangeException(
                    nameof(scoreCount),
                    "The number of scores cannot be negative.");
            }

            double[] scores = new double[scoreCount];

            for (int i = 0; i < scores.Length; i++)
            {
                scores[i] = ReadDouble();
            }

            int[] validScores = findValidScores(scores);

            if (validScores == null)
            {
                Console.WriteLine("No valid score found.");
                return;
            }

            Console.WriteLine(
                "Valid Scores = [" + string.Join(", ", validScores) + "]");
        }

        // A valid score must be an integer in the inclusive range 1 to 100.
        // The integer requirement follows the question's positive-integer
        // input description and the original Java implementation's check.
        public static bool ValidateScore(double score)
        {
            return score > 0 &&
                   score <= 100 &&
                   score == Math.Truncate(score);
        }

        // Returns the valid scores in their original order, including duplicates.
        // Returns null when the input is null/empty or contains no valid score.
        public static int[] findValidScores(double[] scores)
        {
            if (scores == null || scores.Length == 0)
            {
                return null;
            }

            List<int> validScores = new List<int>();

            foreach (double score in scores)
            {
                if (ValidateScore(score))
                {
                    validScores.Add((int)score);
                }
            }

            return validScores.Count == 0
                ? null
                : validScores.ToArray();
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value;
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }
}
