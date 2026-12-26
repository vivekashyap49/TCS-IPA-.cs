using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace IPA34
{
    public class Solution
    {
        public static void Main(string[] args)
        {
            int playerCount = ReadInt();
            if (playerCount < 0)
            {
                throw new ArgumentOutOfRangeException(
                    nameof(playerCount),
                    "Player count cannot be negative.");
            }

            Player3[] players = new Player3[playerCount];

            for (int i = 0; i < players.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                string country = ReadRequiredLine();
                int matchesPlayed = ReadInt();
                int runsScored = ReadInt();

                players[i] = new Player3(
                    id,
                    name,
                    country,
                    matchesPlayed,
                    runsScored);
            }

            string requestedCountry = ReadRequiredLine();
            int minimumRuns = ReadInt();

            Player3[] matchingPlayers = findPlayerName(
                players,
                requestedCountry,
                minimumRuns);

            if (matchingPlayers == null)
            {
                Console.WriteLine("No player found");
                return;
            }

            // OrderBy is stable: players with equal names (ignoring case)
            // retain their original input order.
            Player3[] sortedPlayers = matchingPlayers
                .OrderBy(
                    player => player.getName(),
                    StringComparer.OrdinalIgnoreCase)
                .ToArray();

            foreach (Player3 player in sortedPlayers)
            {
                // The sample output uses a colon without surrounding spaces.
                Console.WriteLine(
                    player.getId() + ":" + player.getName());
            }
        }

        // Select players from the requested country whose runs are strictly
        // greater than the supplied threshold. Return null when no player
        // satisfies both conditions.
        public static Player3[] findPlayerName(
            Player3[] players,
            string country,
            int minimumRuns)
        {
            if (players == null || country == null)
            {
                return null;
            }

            List<Player3> matchingPlayers = new List<Player3>();

            foreach (Player3 player in players)
            {
                if (player != null &&
                    string.Equals(
                        player.getCountry(),
                        country,
                        StringComparison.OrdinalIgnoreCase) &&
                    player.getRunsScored() > minimumRuns)
                {
                    matchingPlayers.Add(player);
                }
            }

            return matchingPlayers.Count == 0
                ? null
                : matchingPlayers.ToArray();
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException(
                    "Unexpected end of input.");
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
    }

    public class Player3
    {
        private int id;
        private string name;
        private string country;
        private int matchesPlayed;
        private int runsScored;

        public Player3(
            int id,
            string name,
            string country,
            int matchesPlayed,
            int runsScored)
        {
            this.id = id;
            this.name = name;
            this.country = country;
            this.matchesPlayed = matchesPlayed;
            this.runsScored = runsScored;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int value)
        {
            id = value;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string value)
        {
            name = value;
        }

        public string getCountry()
        {
            return country;
        }

        public void setCountry(string value)
        {
            country = value;
        }

        public int getMatchesPlayed()
        {
            return matchesPlayed;
        }

        public void setMatchesPlayed(int value)
        {
            matchesPlayed = value;
        }

        public int getRunsScored()
        {
            return runsScored;
        }

        public void setRunsScored(int value)
        {
            runsScored = value;
        }
    }
}
