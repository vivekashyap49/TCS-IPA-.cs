using System;
using System.Globalization;

namespace IPA16
{
    public class Solution
    {
        private const int VesselCount = 4;

        public static void Main(string[] args)
        {
            NavalVessel[] vessels = new NavalVessel[VesselCount];

            for (int i = 0; i < vessels.Length; i++)
            {
                int vesselId = ReadInt();
                string vesselName = ReadRequiredLine();
                int plannedVoyages = ReadInt();
                int completedVoyages = ReadInt();
                string purpose = ReadRequiredLine();

                vessels[i] = new NavalVessel(
                    vesselId, vesselName, plannedVoyages, completedVoyages, purpose);
            }

            int requiredPercentage = ReadInt();
            string requestedPurpose = ReadRequiredLine();

            int averageCompletedVoyages =
                findAvgVoyagesByPct(vessels, requiredPercentage);

            if (averageCompletedVoyages != 0)
            {
                Console.WriteLine(averageCompletedVoyages);
            }

            NavalVessel matchingVessel = findVesselByGrade(vessels, requestedPurpose);

            if (matchingVessel == null)
            {
                Console.WriteLine(
                    "No Naval Vessel is available with the specified purpose");
                return;
            }

            Console.WriteLine(
                matchingVessel.VesselName + "%" + matchingVessel.Classification);
        }

        public static int findAvgVoyagesByPct(NavalVessel[] vessels, int percentage)
        {
            if (vessels == null)
            {
                return 0;
            }

            long completedVoyageTotal = 0;
            int qualifyingVesselCount = 0;

            foreach (NavalVessel vessel in vessels)
            {
                if (vessel == null)
                {
                    continue;
                }

                int completionPercentage = GetCompletionPercentage(vessel);

                if (completionPercentage >= percentage)
                {
                    completedVoyageTotal += vessel.NoOfVoyagesCompleted;
                    qualifyingVesselCount++;
                }
            }

            if (qualifyingVesselCount == 0)
            {
                return 0;
            }

            return (int)(completedVoyageTotal / qualifyingVesselCount);
        }

        public static NavalVessel findVesselByGrade(
            NavalVessel[] vessels, string purpose)
        {
            if (vessels == null || string.IsNullOrWhiteSpace(purpose))
            {
                return null;
            }

            foreach (NavalVessel vessel in vessels)
            {
                if (vessel == null ||
                    !string.Equals(
                        vessel.Purpose, purpose, StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                int completionPercentage = GetCompletionPercentage(vessel);
                vessel.Classification = GetClassification(completionPercentage);
                return vessel;
            }

            return null;
        }

        private static int GetCompletionPercentage(NavalVessel vessel)
        {
            if (vessel.NoOfVoyagesPlanned <= 0)
            {
                return 0;
            }

            return (int)((long)vessel.NoOfVoyagesCompleted * 100 /
                         vessel.NoOfVoyagesPlanned);
        }

        private static string GetClassification(int percentage)
        {
            if (percentage == 100)
            {
                return "Star";
            }

            if (percentage >= 80 && percentage <= 99)
            {
                return "Leader";
            }

            if (percentage >= 55 && percentage <= 79)
            {
                return "Inspirer";
            }

            return "Striver";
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

    public class NavalVessel
    {
        public int VesselId { get; set; }
        public string VesselName { get; set; }
        public int NoOfVoyagesPlanned { get; set; }
        public int NoOfVoyagesCompleted { get; set; }
        public string Purpose { get; set; }
        public string Classification { get; set; }

        public NavalVessel(
            int vesselId,
            string vesselName,
            int noOfVoyagesPlanned,
            int noOfVoyagesCompleted,
            string purpose)
        {
            VesselId = vesselId;
            VesselName = vesselName;
            NoOfVoyagesPlanned = noOfVoyagesPlanned;
            NoOfVoyagesCompleted = noOfVoyagesCompleted;
            Purpose = purpose;
            Classification = string.Empty;
        }
    }
}