using System;
using System.Globalization;
using System.Linq;

namespace Practice_PlayerIPA
{
    public class PlayerIPA
    {
        private const int PlayerCount = 4;

        public static void Main(string[] args)
        {
            Player[] players = new Player[PlayerCount];

            for (int i = 0; i < players.Length; i++)
            {
                int id = ReadIntLine();
                string name = ReadRequiredLine();
                int runs = ReadIntLine();
                string playerType = ReadRequiredLine();
                string matchType = ReadRequiredLine();

                players[i] = new Player(id, name, runs, playerType, matchType);
            }

            string requestedPlayerType = ReadRequiredLine();
            string requestedMatchType = ReadRequiredLine();

            int? lowestRuns = LowestRuns(players, requestedPlayerType);

            if (lowestRuns.HasValue)
            {
                Console.WriteLine(lowestRuns.Value);
            }
            else
            {
                Console.WriteLine("No such player");
            }

            int[] ids = AssId(players, requestedMatchType);

            if (ids == null)
            {
                Console.WriteLine("No Player with given match Type");
                return;
            }

            for (int i = ids.Length - 1; i >= 0; i--)
            {
                Console.WriteLine(ids[i]);
            }
        }

        public static int? LowestRuns(Player[] players, string playerType)
        {
            if (players == null || playerType == null)
            {
                return null;
            }

            int[] matchingRuns = players
                .Where(player =>
                    player != null &&
                    string.Equals(
                        player.getPlayerType(),
                        playerType,
                        StringComparison.OrdinalIgnoreCase))
                .Select(player => player.getRuns())
                .ToArray();

            return matchingRuns.Length == 0
                ? (int?)null
                : matchingRuns.Min();
        }

        public static int[] AssId(Player[] players, string matchType)
        {
            if (players == null || matchType == null)
            {
                return null;
            }

            int[] ids = players
                .Where(player =>
                    player != null &&
                    string.Equals(
                        player.getMatchType(),
                        matchType,
                        StringComparison.OrdinalIgnoreCase))
                .Select(player => player.getId())
                .OrderBy(id => id)
                .ToArray();

            return ids.Length == 0 ? null : ids;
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

        private static int ReadIntLine()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }

    public class Player
    {
        private int id;
        private string name;
        private int runs;
        private string playerType;
        private string matchType;

        public Player(int id, string name, int runs, string playerType, string matchType)
        {
            this.id = id;
            this.name = name;
            this.runs = runs;
            this.playerType = playerType;
            this.matchType = matchType;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getName() { return name; }
        public void setName(string value) { name = value; }

        public int getRuns() { return runs; }
        public void setRuns(int value) { runs = value; }

        public string getPlayerType() { return playerType; }
        public void setPlayerType(string value) { playerType = value; }

        public string getMatchType() { return matchType; }
        public void setMatchType(string value) { matchType = value; }
    }
}