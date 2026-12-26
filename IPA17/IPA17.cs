using System;
using System.Globalization;
using System.Linq;

namespace IPA17
{
    public class Solution
    {
        private const int StudentCount = 4;
        private const string DateFormat = "dd/MM/yyyy";

        public static void Main(string[] args)
        {
            Student[] students = new Student[StudentCount];

            for (int i = 0; i < students.Length; i++)
            {
                int rollNo = ReadInt();
                string name = ReadRequiredLine();
                string subject = ReadRequiredLine();
                char grade = ReadRequiredLine().Trim()[0];
                string dateText = ReadRequiredLine();

                DateTime date = DateTime.ParseExact(
                    dateText,
                    DateFormat,
                    CultureInfo.InvariantCulture);

                students[i] = new Student(rollNo, name, subject, grade, dateText);
            }

            char requiredGrade = ReadRequiredLine().Trim()[0];
            int requiredMonth = ReadInt();

            Student[] matchingStudents =
                findStudentByGradeAndMonth(students, requiredGrade, requiredMonth);

            if (matchingStudents == null)
            {
                Console.WriteLine("No student found");
                return;
            }

            foreach (Student student in matchingStudents)
            {
                Console.WriteLine(student.Name);
                Console.WriteLine(student.Subject);
            }

            Console.WriteLine(matchingStudents.Length);
        }

        public static Student[] findStudentByGradeAndMonth(
            Student[] students, char grade, int month)
        {
            if (students == null || month < 1 || month > 12)
            {
                return null;
            }

            Student[] result = students
                .Where(student =>
                    student != null &&
                    student.Grade == grade &&
                    DateTime.ParseExact(
                        student.Date,
                        DateFormat,
                        CultureInfo.InvariantCulture).Month == month)
                .OrderBy(student => student.RollNo)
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

    public class Student
    {
        public int RollNo { get; private set; }
        public string Name { get; private set; }
        public string Subject { get; private set; }
        public char Grade { get; private set; }
        public string Date { get; private set; }

        public Student(int rollNo, string name, string subject, char grade, string date)
        {
            RollNo = rollNo;
            Name = name;
            Subject = subject;
            Grade = grade;
            Date = date;
        }
    }
}