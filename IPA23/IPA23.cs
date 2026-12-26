using System;
using System.Globalization;

namespace IPA23
{
    public class Solution
    {
        private const int InstitutionCount = 4;

        public static void Main(string[] args)
        {
            Institution[] institutions = new Institution[InstitutionCount];

            for (int i = 0; i < institutions.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int studentsPlaced = ReadInt();
                int studentsCleared = ReadInt();
                string location = ReadRequiredLine();

                institutions[i] = new Institution(
                    id, name, studentsPlaced, studentsCleared, location);
            }

            string searchLocation = ReadRequiredLine();
            string searchInstitutionName = ReadRequiredLine();

            int clearedStudents =
                FindNumClearancedByLoc(institutions, searchLocation);

            if (clearedStudents > 0)
            {
                Console.WriteLine(clearedStudents);
            }
            else
            {
                Console.WriteLine(
                    "There are no cleared students in this particular location");
            }

            Institution matchingInstitution =
                UpdateInstitutionGrade(institutions, searchInstitutionName);

            if (matchingInstitution != null)
            {
                Console.WriteLine(
                    matchingInstitution.getInstitutionName() + "::" +
                    matchingInstitution.getGrade());
            }
            else
            {
                Console.WriteLine(
                    "No Institute is available with the specified name");
            }
        }

        public static int FindNumClearancedByLoc(
            Institution[] institutions, string location)
        {
            if (institutions == null || location == null)
            {
                return 0;
            }

            int totalCleared = 0;

            foreach (Institution institution in institutions)
            {
                if (institution != null &&
                    string.Equals(
                        institution.getLocation(),
                        location,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalCleared += institution.getNoOfStudentsCleared();
                }
            }

            return totalCleared;
        }

        public static Institution UpdateInstitutionGrade(
            Institution[] institutions, string institutionName)
        {
            if (institutions == null || institutionName == null)
            {
                return null;
            }

            foreach (Institution institution in institutions)
            {
                if (institution == null ||
                    !string.Equals(
                        institution.getInstitutionName(),
                        institutionName,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                // Use double arithmetic to avoid integer division.
                double rating =
                    institution.getNoOfStudentsPlaced() * 100.0 /
                    institution.getNoOfStudentsCleared();

                institution.setGrade(rating >= 80.0 ? "A" : "B");
                return institution;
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

    public class Institution
    {
        private int institutionId;
        private string institutionName;
        private int noOfStudentsPlaced;
        private int noOfStudentsCleared;
        private string location;
        private string grade;

        public Institution(
            int institutionId,
            string institutionName,
            int noOfStudentsPlaced,
            int noOfStudentsCleared,
            string location)
        {
            this.institutionId = institutionId;
            this.institutionName = institutionName;
            this.noOfStudentsPlaced = noOfStudentsPlaced;
            this.noOfStudentsCleared = noOfStudentsCleared;
            this.location = location;
            grade = null;
        }

        public int getInstitutionId() { return institutionId; }
        public void setInstitutionId(int value) { institutionId = value; }

        public string getInstitutionName() { return institutionName; }
        public void setInstitutionName(string value) { institutionName = value; }

        public int getNoOfStudentsPlaced() { return noOfStudentsPlaced; }
        public void setNoOfStudentsPlaced(int value) { noOfStudentsPlaced = value; }

        public int getNoOfStudentsCleared() { return noOfStudentsCleared; }
        public void setNoOfStudentsCleared(int value) { noOfStudentsCleared = value; }

        public string getLocation() { return location; }
        public void setLocation(string value) { location = value; }

        public string getGrade() { return grade; }
        public void setGrade(string value) { grade = value; }
    }
}