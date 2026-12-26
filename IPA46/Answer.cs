using System;
using System.Globalization;
using System.Collections.Generic;

namespace IPA46_Answer
{
    public class Answer
    {
        private const int PlayerCount = 4;

        public static void Main(string[] args)
        {
            Player[] players = new Player[PlayerCount];

            for (int i = 0; i < players.Length; i++)
            {
                int id = ReadInt();
                string country = ReadRequiredLine();
                string side = ReadRequiredLine();
                double price = ReadDouble();

                players[i] = new Player(id, country, side, price);
            }

            string requestedSide = ReadRequiredLine();
            Player[] matchingPlayers = searchPlayerForMatch(
                players,
                requestedSide);

            if (matchingPlayers.Length == 0)
            {
                Console.WriteLine("NA");
                return;
            }

            // The question asks main() to sort the IDs before displaying them.
            Array.Sort(
                matchingPlayers,
                (first, second) => first.getId().CompareTo(second.getId()));

            foreach (Player player in matchingPlayers)
            {
                Console.WriteLine(player.getId());
            }
        }

        // Returns every player whose side exactly matches the requested side,
        // ignoring letter case. The returned objects remain in input order;
        // main() is responsible for sorting them by ID.
        public static Player[] searchPlayerForMatch(
            Player[] players,
            string requestedSide)
        {
            if (players == null ||
                players.Length == 0 ||
                string.IsNullOrWhiteSpace(requestedSide))
            {
                return Array.Empty<Player>();
            }

            List<Player> matchingPlayers = new List<Player>();

            foreach (Player player in players)
            {
                if (player == null)
                {
                    continue;
                }

                if (string.Equals(
                    player.getSide(),
                    requestedSide,
                    StringComparison.OrdinalIgnoreCase))
                {
                    matchingPlayers.Add(player);
                }
            }

            return matchingPlayers.ToArray();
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

    public class Player
    {
        private int id;
        private string country;
        private string side;
        private double price;

        public Player(int id, string country, string side, double price)
        {
            this.id = id;
            this.country = country;
            this.side = side;
            this.price = price;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int id)
        {
            this.id = id;
        }

        public string getCountry()
        {
            return country;
        }

        public void setCountry(string country)
        {
            this.country = country;
        }

        public string getSide()
        {
            return side;
        }

        public void setSide(string side)
        {
            this.side = side;
        }

        public double getPrice()
        {
            return price;
        }

        public void setPrice(double price)
        {
            this.price = price;
        }
    }
}
