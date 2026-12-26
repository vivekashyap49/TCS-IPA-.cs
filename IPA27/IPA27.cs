using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace IPA27
{
    public class Solution
    {
        private const int SimCount = 4;

        public static void Main(string[] args)
        {
            Sim2[] sims = new Sim2[SimCount];

            for (int i = 0; i < sims.Length; i++)
            {
                int id = ReadInt();
                string company = ReadRequiredLine();
                int balance = ReadInt();
                double ratePerSecond = ReadDouble();
                string circle = ReadRequiredLine();

                sims[i] = new Sim2(
                    id, company, balance, ratePerSecond, circle);
            }

            string searchCircle = ReadRequiredLine();
            double searchRate = ReadDouble();

            Sim2[] matches = matchAndSort(sims, searchCircle, searchRate);

            if (matches == null)
            {
                // Preserve the source program's blank line for no matches.
                Console.WriteLine();
                return;
            }

            foreach (Sim2 sim in matches)
            {
                Console.WriteLine(sim.getId());
            }
        }

        public static Sim2[] matchAndSort(
            Sim2[] sims, string searchCircle, double searchRate)
        {
            if (sims == null || searchCircle == null)
            {
                return null;
            }

            List<Sim2> matches = new List<Sim2>();

            foreach (Sim2 sim in sims)
            {
                if (sim == null)
                {
                    continue;
                }

                bool circleMatches = string.Equals(
                    sim.getCircle(),
                    searchCircle,
                    StringComparison.OrdinalIgnoreCase);

                bool requestedRateIsGreater =
                    searchRate > sim.getRps();

                if (circleMatches && requestedRateIsGreater)
                {
                    matches.Add(sim);
                }
            }

            if (matches.Count == 0)
            {
                return null;
            }

            // OrderByDescending is stable: equal balances retain input order.
            return matches
                .OrderByDescending(sim => sim.getBalance())
                .ToArray();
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

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }

    public class Sim2
    {
        private int id;
        private string company;
        private int balance;
        private double rps;
        private string circle;

        public Sim2(
            int id, string company, int balance, double rps, string circle)
        {
            this.id = id;
            this.company = company;
            this.balance = balance;
            this.rps = rps;
            this.circle = circle;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getCompany() { return company; }
        public void setCompany(string value) { company = value; }

        public int getBalance() { return balance; }
        public void setBalance(int value) { balance = value; }

        public double getRps() { return rps; }
        public void setRps(double value) { rps = value; }

        public string getCircle() { return circle; }
        public void setCircle(string value) { circle = value; }
    }
}