using System;
using System.Globalization;

namespace IPA51_Answer
{
    public class Answer
    {
        private const int BeachCount = 4;

        public static void Main(string[] args)
        {
            Beach[] beaches = new Beach[BeachCount];

            for (int i = 0; i < beaches.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int rating = ReadInt();
                int cost = ReadInt();

                beaches[i] = new Beach(id, name, rating, cost);
            }

            string requestedName = ReadRequiredLine();
            int minimumCost = ReadInt();

            int leastRating = findLeastRatingWithName(
                beaches,
                requestedName,
                minimumCost);

            if (leastRating == 0)
            {
                Console.WriteLine("No beach found");
            }
            else
            {
                Console.WriteLine(leastRating);
            }
        }

        // Finds the minimum rating among beaches with the requested name
        // and a cost strictly greater than minimumCost.
        public static int findLeastRatingWithName(
            Beach[] beaches,
            string requestedName,
            int minimumCost)
        {
            if (beaches == null ||
                beaches.Length == 0 ||
                requestedName == null)
            {
                return 0;
            }

            bool found = false;
            int minimumRating = int.MaxValue;

            foreach (Beach beach in beaches)
            {
                if (beach == null)
                {
                    continue;
                }

                bool nameMatches = string.Equals(
                    beach.getName(),
                    requestedName,
                    StringComparison.OrdinalIgnoreCase);

                if (!nameMatches || beach.getCost() <= minimumCost)
                {
                    continue;
                }

                if (!found || beach.getRating() < minimumRating)
                {
                    minimumRating = beach.getRating();
                    found = true;
                }
            }

            return found ? minimumRating : 0;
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

    public class Beach
    {
        private int id;
        private string name;
        private int rating;
        private int cost;

        public Beach(int id, string name, int rating, int cost)
        {
            this.id = id;
            this.name = name;
            this.rating = rating;
            this.cost = cost;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int id)
        {
            this.id = id;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string name)
        {
            this.name = name;
        }

        public int getRating()
        {
            return rating;
        }

        public void setRating(int rating)
        {
            this.rating = rating;
        }

        public int getCost()
        {
            return cost;
        }

        public void setCost(int cost)
        {
            this.cost = cost;
        }
    }
}
