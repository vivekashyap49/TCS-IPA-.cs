using System;
using System.Globalization;

namespace IPA17Alternate
{
    public class AlternateSolution
    {
        private const int StudentCount = 4;
        private const string DateFormat = "dd/MM/yyyy";

        public static void Main(string[] args)
        {
            StudentRecord[] students = new StudentRecord[StudentCount];

            for (int i = 0; i < students.Length; i++)
            {
                int rollNo = ReadInt();
                string name = ReadRequiredLine();
                string subject = ReadRequiredLine();
                char grade = ReadRequiredLine().Trim()[0];
                string date = ReadRequiredLine();

                // Validate the complete date once while reading the record.
                DateTime.ParseExact(date, DateFormat, CultureInfo.InvariantCulture);
                students[i] = new StudentRecord(rollNo, name, subject, grade, date);
            }

            char requiredGrade = ReadRequiredLine().Trim()[0];
            int requiredMonth = ReadInt();

            StudentRecord[] result = findStudent(students, requiredGrade, requiredMonth);

            if (result == null)
            {
                Console.WriteLine("No student found");
                return;
            }

            foreach (StudentRecord student in result)
            {
                Console.WriteLine(student.Name);
                Console.WriteLine(student.Subject);
            }

            Console.WriteLine(result.Length);
        }

        // Alternative implementation: filter and sort with ordinary loops.
        public static StudentRecord[] findStudent(
            StudentRecord[] students, char grade, int month)
        {
            if (students == null || month < 1 || month > 12)
            {
                return null;
            }

            int matchCount = 0;

            foreach (StudentRecord student in students)
            {
                if (student == null)
                {
                    continue;
                }

                int studentMonth = DateTime.ParseExact(
                    student.Date,
                    DateFormat,
                    CultureInfo.InvariantCulture).Month;

                if (student.Grade == grade && studentMonth == month)
                {
                    matchCount++;
                }
            }

            if (matchCount == 0)
            {
                return null;
            }

            StudentRecord[] matches = new StudentRecord[matchCount];
            int index = 0;

            foreach (StudentRecord student in students)
            {
                if (student == null)
                {
                    continue;
                }

                int studentMonth = DateTime.ParseExact(
                    student.Date,
                    DateFormat,
                    CultureInfo.InvariantCulture).Month;

                if (student.Grade == grade && studentMonth == month)
                {
                    matches[index++] = student;
                }
            }

            // Insertion sort keeps the matching records in ascending roll-number order.
            for (int i = 1; i < matches.Length; i++)
            {
                StudentRecord current = matches[i];
                int j = i - 1;

                while (j >= 0 && matches[j].RollNo > current.RollNo)
                {
                    matches[j + 1] = matches[j];
                    j--;
                }

                matches[j + 1] = current;
            }

            return matches;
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

    public class StudentRecord
    {
        public int RollNo { get; private set; }
        public string Name { get; private set; }
        public string Subject { get; private set; }
        public char Grade { get; private set; }
        public string Date { get; private set; }

        public StudentRecord(int rollNo, string name, string subject, char grade, string date)
        {
            RollNo = rollNo;
            Name = name;
            Subject = subject;
            Grade = grade;
            Date = date;
        }
    }
}