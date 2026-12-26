using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace IPA07
{
    /// <summary>
    /// Represents a mobile SIM subscription.
    /// </summary>
    public sealed class Sim
    {
        private int _simId;
        private string _customerName;
        private double _balance;
        private double _ratePerSecond;
        private string _circle;

        public int SimId
        {
            get => _simId;
            set => _simId = value;
        }

        public string CustomerName
        {
            get => _customerName;
            set => _customerName = value;
        }

        public double Balance
        {
            get => _balance;
            set => _balance = value;
        }

        public double RatePerSecond
        {
            get => _ratePerSecond;
            set => _ratePerSecond = value;
        }

        public string Circle
        {
            get => _circle;
            set => _circle = value;
        }

        public Sim(int simId, string customerName, double balance, double ratePerSecond, string circle)
        {
            _simId = simId;
            _customerName = customerName;
            _balance = balance;
            _ratePerSecond = ratePerSecond;
            _circle = circle;
        }
    }

    /// <summary>
    /// Contains the customer-circle transfer operation required by the question.
    /// </summary>
    public static class Solution
    {
        /// <summary>
        /// Transfers every SIM in circle1 to circle2 and returns those SIMs
        /// sorted by rate per second in descending order.
        /// Returns null when no SIM belongs to circle1.
        /// </summary>
        public static Sim[] transferCustomerCircle(Sim[] sims, string circle1, string circle2)
        {
            if (sims == null || string.IsNullOrWhiteSpace(circle1))
            {
                return null;
            }

            List<Sim> transferredSims = new List<Sim>();

            foreach (Sim sim in sims)
            {
                if (sim == null)
                {
                    continue;
                }

                if (string.Equals(sim.Circle, circle1, StringComparison.OrdinalIgnoreCase))
                {
                    sim.Circle = circle2;
                    transferredSims.Add(sim);
                }
            }

            if (transferredSims.Count == 0)
            {
                return null;
            }

            // OrderByDescending is stable, so equal rates retain input order.
            return transferredSims
                .OrderByDescending(sim => sim.RatePerSecond)
                .ToArray();
        }
    }

    public static class IPA7
    {
        private const int SimCount = 5;

        public static void Main()
        {
            Sim[] sims = new Sim[SimCount];

            for (int i = 0; i < SimCount; i++)
            {
                int simId = ReadInt();
                string customerName = ReadRequiredLine();
                double balance = ReadDouble();
                double ratePerSecond = ReadDouble();
                string circle = ReadRequiredLine();

                sims[i] = new Sim(simId, customerName, balance, ratePerSecond, circle);
            }

            string circleToTransfer = ReadRequiredLine();
            string newCircle = ReadRequiredLine();

            Sim[] transferredSims =
                Solution.transferCustomerCircle(sims, circleToTransfer, newCircle);

            if (transferredSims == null)
            {
                return;
            }

            foreach (Sim sim in transferredSims)
            {
                Console.WriteLine(
                    sim.SimId.ToString(CultureInfo.InvariantCulture) + " " +
                    sim.CustomerName + " " +
                    sim.Circle + " " +
                    sim.RatePerSecond.ToString("G", CultureInfo.InvariantCulture));
            }
        }

        // Compatibility wrapper for the method name used in the source Java file.
        public static Sim[] transfer(Sim[] sims, string circle1, string circle2)
        {
            return Solution.transferCustomerCircle(sims, circle1, circle2);
        }

        private static string ReadRequiredLine()
        {
            string line = Console.ReadLine();

            if (line == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return line.Trim();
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
}
