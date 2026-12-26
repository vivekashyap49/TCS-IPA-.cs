using System;
using System.Globalization;

namespace IPA03
{
    /// <summary>
    /// Stores the details of one student.
    /// Auto-properties provide private backing fields with public getters/setters.
    /// </summary>
    internal sealed class Student
    {
        public int RollNo { get; set; }
        public string Name { get; set; }
        public string Branch { get; set; }
        public double Score { get; set; }
        public bool IsDayScholar { get; set; }

        public Student(int rollNo, string name, string branch, double score, bool isDayScholar)
        {
            RollNo = rollNo;
            Name = name;
            Branch = branch;
            Score = score;
            IsDayScholar = isDayScholar;
        }
    }

    internal static class StudentProgram
    {
        private const int StudentCount = 4;

        public static void Main()
        {
            Student[] students = new Student[StudentCount];

            // Input order: roll number, name, branch, score, day-scholar flag.
            for (int i = 0; i < StudentCount; i++)
            {
                int rollNo = ReadInt();
                string name = ReadRequiredLine();
                string branch = ReadRequiredLine();
                double score = ReadDouble();
                bool isDayScholar = ReadBoolean();

                students[i] = new Student(rollNo, name, branch, score, isDayScholar);
            }

            int dayScholarCount = FindCountOfDayScholarStudents(students);

            if (dayScholarCount > 0)
            {
                Console.WriteLine(dayScholarCount);
            }
            else
            {
                Console.WriteLine("There are no such dayscholar students");
            }

            Student secondHighest = FindStudentWithSecondHighestScore(students);

            if (secondHighest == null)
            {
                Console.WriteLine("There are no student from non day scholar");
            }
            else
            {
                string formattedScore = secondHighest.Score.ToString(
                    "0.0################",
                    CultureInfo.InvariantCulture);

                Console.WriteLine(
                    secondHighest.RollNo + "#" +
                    secondHighest.Name + "#" +
                    formattedScore);
            }
        }

        /// <summary>
        /// Counts day scholars whose score is strictly greater than 80.
        /// A score of exactly 80 does not qualify.
        /// </summary>
        public static int FindCountOfDayScholarStudents(Student[] students)
        {
            int count = 0;

            foreach (Student student in students)
            {
                if (student.IsDayScholar && student.Score > 80)
                {
                    count++;
                }
            }

            return count;
        }

        /// <summary>
        /// Returns the second-highest scoring student among non-day-scholars.
        /// Returns null when fewer than two non-day-scholars exist.
        /// The question guarantees that the day-scholar/score combination is unique,
        /// so scores among non-day-scholars are unique.
        /// </summary>
        public static Student FindStudentWithSecondHighestScore(Student[] students)
        {
            Student highestScorer = null;
            Student secondHighestScorer = null;

            foreach (Student student in students)
            {
                if (student.IsDayScholar)
                {
                    continue;
                }

                if (highestScorer == null || student.Score > highestScorer.Score)
                {
                    secondHighestScorer = highestScorer;
                    highestScorer = student;
                }
                else if (secondHighestScorer == null ||
                         student.Score > secondHighestScorer.Score)
                {
                    secondHighestScorer = student;
                }
            }

            return secondHighestScorer;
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
            return int.Parse(ReadRequiredLine(), CultureInfo.InvariantCulture);
        }

        private static double ReadDouble()
        {
            return double.Parse(ReadRequiredLine(), CultureInfo.InvariantCulture);
        }

        private static bool ReadBoolean()
        {
            return bool.Parse(ReadRequiredLine());
        }
    }
}
