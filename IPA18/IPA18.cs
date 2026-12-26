using System;
using System.Globalization;
using System.Linq;

namespace IPA18
{
    public class MyClass
    {
        private const int AntennaCount = 4;

        public static void Main(string[] args)
        {
            Antenna[] antennas = new Antenna[AntennaCount];

            for (int i = 0; i < antennas.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                string projectLead = ReadRequiredLine();
                double vswr = ReadDouble();

                antennas[i] = new Antenna(id, name, projectLead, vswr);
            }

            string requestedName = ReadRequiredLine();
            double maximumVswr = ReadDouble();

            int antennaId = searchAntennaByName(antennas, requestedName);

            if (antennaId == 0)
            {
                // Keep the source repository's sample-output wording.
                Console.WriteLine("There is no antenna with given parameter");
            }
            else
            {
                Console.WriteLine(antennaId);
            }

            Antenna[] matchingAntennas =
                sortAntennaByVSWR(antennas, maximumVswr);

            if (matchingAntennas == null)
            {
                Console.WriteLine("No Antenna found");
                return;
            }

            foreach (Antenna antenna in matchingAntennas)
            {
                Console.WriteLine(antenna.ProjectLead);
            }
        }

        public static int searchAntennaByName(Antenna[] antennas, string name)
        {
            if (antennas == null || name == null)
            {
                return 0;
            }

            foreach (Antenna antenna in antennas)
            {
                if (antenna != null &&
                    string.Equals(
                        antenna.AntennaName,
                        name,
                        StringComparison.OrdinalIgnoreCase))
                {
                    return antenna.AntennaId;
                }
            }

            return 0;
        }

        public static Antenna[] sortAntennaByVSWR(
            Antenna[] antennas, double maximumVswr)
        {
            if (antennas == null)
            {
                return null;
            }

            Antenna[] result = antennas
                .Where(antenna =>
                    antenna != null && antenna.AntennaVSWR < maximumVswr)
                .OrderBy(antenna => antenna.AntennaVSWR)
                .ToArray();

            return result.Length == 0 ? null : result;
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

    public class Antenna
    {
        public int AntennaId { get; private set; }
        public string AntennaName { get; private set; }
        public string ProjectLead { get; private set; }
        public double AntennaVSWR { get; private set; }

        public Antenna(
            int antennaId, string antennaName, string projectLead, double antennaVSWR)
        {
            AntennaId = antennaId;
            AntennaName = antennaName;
            ProjectLead = projectLead;
            AntennaVSWR = antennaVSWR;
        }

        public int getId() { return AntennaId; }
        public void setId(int value) { AntennaId = value; }

        public string getName() { return AntennaName; }
        public void setName(string value) { AntennaName = value; }

        public string getLead() { return ProjectLead; }
        public void setLead(string value) { ProjectLead = value; }

        public double getVSWR() { return AntennaVSWR; }
        public void setVSWR(double value) { AntennaVSWR = value; }
    }
}