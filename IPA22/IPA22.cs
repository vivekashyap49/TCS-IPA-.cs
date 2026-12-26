using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA22
{
    public class Solution
    {
        private const int AssociateCount = 5;

        public static void Main(string[] args)
        {
            Associate[] associates = new Associate[AssociateCount];

            for (int i = 0; i < associates.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                string technology = ReadRequiredLine();
                int experienceInYears = ReadInt();

                associates[i] = new Associate(
                    id, name, technology, experienceInYears);
            }

            string searchTechnology = ReadRequiredLine();

            Associate[] matchingAssociates =
                associatesForGivenTechnology(associates, searchTechnology);

            if (matchingAssociates == null)
            {
                return;
            }

            foreach (Associate associate in matchingAssociates)
            {
                Console.WriteLine(associate.getId());
            }
        }

        public static Associate[] associatesForGivenTechnology(
            Associate[] associates, string searchTechnology)
        {
            if (associates == null || searchTechnology == null)
            {
                return null;
            }

            List<Associate> matches = new List<Associate>();

            foreach (Associate associate in associates)
            {
                if (associate == null)
                {
                    continue;
                }

                bool technologyMatches = string.Equals(
                    associate.getTechnology(),
                    searchTechnology,
                    StringComparison.OrdinalIgnoreCase);

                bool experienceIsMultipleOfFive =
                    associate.getExperienceInYears() % 5 == 0;

                if (technologyMatches && experienceIsMultipleOfFive)
                {
                    matches.Add(associate);
                }
            }

            return matches.Count == 0 ? null : matches.ToArray();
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

    public class Associate
    {
        private int id;
        private string name;
        private string technology;
        private int experienceInYears;

        public Associate(
            int id, string name, string technology, int experienceInYears)
        {
            this.id = id;
            this.name = name;
            this.technology = technology;
            this.experienceInYears = experienceInYears;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getName() { return name; }
        public void setName(string value) { name = value; }

        public string getTechnology() { return technology; }
        public void setTechnology(string value) { technology = value; }

        public int getExperienceInYears() { return experienceInYears; }
        public void setExperienceInYears(int value) { experienceInYears = value; }
    }
}