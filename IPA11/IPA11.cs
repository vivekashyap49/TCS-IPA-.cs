using System;
using System.Globalization;

namespace IPA11
{
    public class Solution
    {
        private const int PlayerCount = 4;
        private const int MinimumEligiblePoints = 20;

        public static void Main(string[] args)
        {
            Player[] players = new Player[PlayerCount];

            for (int i = 0; i < players.Length; i++)
            {
                int playerId = ReadInt();
                string skill = ReadRequiredLine();
                string level = ReadRequiredLine();
                int points = ReadInt();

                players[i] = new Player(playerId, skill, level, points);
            }

            string skillInput = ReadRequiredLine();
            string levelInput = ReadRequiredLine();

            int totalPoints = findPointsForGivenSkill(players, skillInput);

            if (totalPoints > 0)
            {
                Console.WriteLine(totalPoints);
            }
            else
            {
                Console.WriteLine("The given Skill is not available");
            }

            Player matchingPlayer =
                getPlayerBasedOnLevel(players, skillInput, levelInput);

            if (matchingPlayer != null)
            {
                Console.WriteLine(matchingPlayer.PlayerId);
            }
            else
            {
                Console.WriteLine(
                    "No player is available with specified level, skill and eligibility points");
            }
        }

        /// <summary>
        /// Returns the sum of points for every player having the requested skill.
        /// Skill matching is case-insensitive, as required by the question.
        /// </summary>
        public static int findPointsForGivenSkill(Player[] players, string skill)
        {
            if (players == null || string.IsNullOrEmpty(skill))
            {
                return 0;
            }

            int totalPoints = 0;

            foreach (Player player in players)
            {
                if (player != null &&
                    string.Equals(
                        player.Skill,
                        skill,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalPoints += player.Points;
                }
            }

            return totalPoints;
        }

        /// <summary>
        /// Returns the player matching both skill and level whose points are
        /// at least 20. The parameter order (skill, level) matches the source
        /// Java method and the order in which the values are read in Main.
        /// </summary>
        public static Player getPlayerBasedOnLevel(
            Player[] players,
            string skill,
            string level)
        {
            if (players == null ||
                string.IsNullOrEmpty(skill) ||
                string.IsNullOrEmpty(level))
            {
                return null;
            }

            foreach (Player player in players)
            {
                if (player != null &&
                    string.Equals(
                        player.Skill,
                        skill,
                        StringComparison.OrdinalIgnoreCase) &&
                    string.Equals(
                        player.Level,
                        level,
                        StringComparison.OrdinalIgnoreCase) &&
                    player.Points >= MinimumEligiblePoints)
                {
                    return player;
                }
            }

            return null;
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
    }

    public class Player
    {
        private int playerId;
        private string skill;
        private string level;
        private int points;

        public Player(int playerId, string skill, string level, int points)
        {
            this.playerId = playerId;
            this.skill = skill;
            this.level = level;
            this.points = points;
        }

        public int PlayerId
        {
            get { return playerId; }
            set { playerId = value; }
        }

        public string Skill
        {
            get { return skill; }
            set { skill = value; }
        }

        public string Level
        {
            get { return level; }
            set { level = value; }
        }

        public int Points
        {
            get { return points; }
            set { points = value; }
        }
    }
}
