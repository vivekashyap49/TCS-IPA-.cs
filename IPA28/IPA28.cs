using System;
using System.Globalization;

namespace IPA28
{
    public class Solution
    {
        public static void Main(string[] args)
        {
            int count = ReadInt();
            if (count < 0)
            {
                throw new ArgumentOutOfRangeException(
                    nameof(count), "Team count cannot be negative.");
            }

            Team[] teams = new Team[count];

            for (int i = 0; i < teams.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                string country = ReadRequiredLine();
                int runs = ReadInt();

                teams[i] = new Team(id, name, country, runs);
            }

            int minimumRuns = ReadInt();
            string searchCountry = ReadRequiredLine();

            Team result = findPlayer(teams, minimumRuns, searchCountry);

            if (result == null)
            {
                Console.WriteLine(
                    "No team is found from the given country and run");
                return;
            }

            Console.WriteLine(result.gettId());
            Console.WriteLine(result.gettName());
            Console.WriteLine(result.gettCountry());
            Console.WriteLine(result.gettRun());
        }

        // Returns the first team in input order whose country matches
        // and whose runs are strictly greater than minimumRuns.
        public static Team findPlayer(Team[] teams, int minimumRuns, string country)
        {
            if (teams == null || country == null)
            {
                return null;
            }

            foreach (Team team in teams)
            {
                if (team == null)
                {
                    continue;
                }

                bool countryMatches = string.Equals(
                    team.gettCountry(),
                    country,
                    StringComparison.OrdinalIgnoreCase);

                if (countryMatches && team.gettRun() > minimumRuns)
                {
                    return team;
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

    public class Team
    {
        private int tId;
        private string tName;
        private string tCountry;
        private int tRun;

        public Team(int tId, string tName, string tCountry, int tRun)
        {
            this.tId = tId;
            this.tName = tName;
            this.tCountry = tCountry;
            this.tRun = tRun;
        }

        public int gettId() { return tId; }
        public void settId(int value) { tId = value; }

        public string gettName() { return tName; }
        public void settName(string value) { tName = value; }

        public string gettCountry() { return tCountry; }
        public void settCountry(string value) { tCountry = value; }

        public int gettRun() { return tRun; }
        public void settRun(int value) { tRun = value; }
    }
}