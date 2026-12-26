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

            bool hasMatchingPlayer = TryGetLowestRuns(
                players,
                requestedPlayerType,
                out int lowestRuns);

            if (hasMatchingPlayer)
            {
                Console.WriteLine(lowestRuns);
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

        // Preserve the original Java method signature: return 0 when no
        // matching player exists. Main uses TryGetLowestRuns so a genuine
        // zero-run player is not confused with the no-match case.
        public static int LowestRuns(Player[] players, string playerType)
        {
            return TryGetLowestRuns(players, playerType, out int lowestRuns)
                ? lowestRuns
                : 0;
        }

        public static bool TryGetLowestRuns(
            Player[] players,
            string playerType,
            out int lowestRuns)
        {
            lowestRuns = 0;

            if (players == null || playerType == null)
            {
                return false;
            }

            bool found = false;

            foreach (Player player in players)
            {
                if (player == null ||
                    !string.Equals(
                        player.getPType(),
                        playerType,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                if (!found || player.getRuns() < lowestRuns)
                {
                    lowestRuns = player.getRuns();
                    found = true;
                }
            }

            return found;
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
                        player.getMType(),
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

        // Keep the Java source API names for compatibility with translated
        // callers and assessment harnesses.
        public string getPType() { return playerType; }
        public void setPType(string value) { playerType = value; }

        public string getMType() { return matchType; }
        public void setMType(string value) { matchType = value; }

        // Descriptive aliases retained for existing C# callers.
        public string getPlayerType() { return getPType(); }
        public void setPlayerType(string value) { setPType(value); }

        public string getMatchType() { return getMType(); }
        public void setMatchType(string value) { setMType(value); }
    }
}