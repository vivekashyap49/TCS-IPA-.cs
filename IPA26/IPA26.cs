using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA26
{
    public class Solution
    {
        private const int PlayerCount = 4;

        public static void Main(string[] args)
        {
            Player2[] players = new Player2[PlayerCount];

            for (int i = 0; i < players.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int iccRank = ReadInt();
                int matchesPlayed = ReadInt();
                int runsScored = ReadInt();

                players[i] = new Player2(
                    id, name, iccRank, matchesPlayed, runsScored);
            }

            int target = ReadInt();
            double[] averageRuns = findAverageOfRuns(players, target);

            if (averageRuns == null)
            {
                return;
            }

            foreach (double average in averageRuns)
            {
                if (average >= 80.0 && average <= 100.0)
                {
                    Console.WriteLine("Grade A");
                }
                else if (average >= 50.0 && average < 80.0)
                {
                    // The source describes Grade B as 50 to 79.
                    // Since the method returns double averages, use < 80
                    // so fractional averages such as 79.5 are not misgraded.
                    Console.WriteLine("Grade B");
                }
                else
                {
                    Console.WriteLine("Grade C");
                }
            }
        }

        public static double[] findAverageOfRuns(Player2[] players, int target)
        {
            if (players == null)
            {
                return null;
            }

            List<double> averages = new List<double>();

            foreach (Player2 player in players)
            {
                if (player == null ||
                    player.getMatch() < target ||
                    player.getMatch() == 0)
                {
                    continue;
                }

                double average =
                    (double)player.getRun() / player.getMatch();

                averages.Add(average);
            }

            return averages.Count == 0 ? null : averages.ToArray();
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }

    public class Player2
    {
        private int id;
        private string name;
        private int rank;
        private int match;
        private int run;

        public Player2(int id, string name, int rank, int match, int run)
        {
            this.id = id;
            this.name = name;
            this.rank = rank;
            this.match = match;
            this.run = run;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getName() { return name; }
        public void setName(string value) { name = value; }

        public int getRank() { return rank; }
        public void setRank(int value) { rank = value; }

        public int getMatch() { return match; }
        public void setMatch(int value) { match = value; }

        public int getRun() { return run; }
        public void setRun(int value) { run = value; }
    }
}