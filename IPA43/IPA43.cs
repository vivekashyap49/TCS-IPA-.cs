using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA43
{
    public class IPA43
    {
        private const int StudentCount = 4;

        public static void Main(string[] args)
        {
            Student[] students = new Student[StudentCount];

            for (int i = 0; i < students.Length; i++)
            {
                students[i] = new Student(
                    ReadRequiredLine(),
                    ReadRequiredLine(),
                    ReadInt(),
                    ReadChar(),
                    ReadRequiredLine(),
                    ReadInt(),
                    ReadDouble());
            }

            string requestedCourse = ReadRequiredLine();
            double averageGpa = calculateAverageGPA(students);

            if (averageGpa != 0)
            {
                double roundedAverage = Math.Round(
                    averageGpa,
                    1,
                    MidpointRounding.AwayFromZero);

                Console.WriteLine(
                    roundedAverage.ToString("F1", CultureInfo.InvariantCulture));
            }
            else
            {
                Console.WriteLine("Sorry - No students are available");
            }

            Student[] matchingStudents = getStudentsByCourse(
                students,
                requestedCourse);

            if (matchingStudents.Length > 0)
            {
                foreach (Student student in matchingStudents)
                {
                    Console.WriteLine(student.getN());
                    Console.WriteLine(student.getR());
                    Console.WriteLine(FormatDouble(student.getGpa()));
                }
            }
            else
            {
                Console.WriteLine(
                    "Sorry - No students are available for the given course");
            }
        }

        // Returns the arithmetic mean of all non-null students' GPAs.
        // Returns 0 when the array is null, empty, or has no non-null entries.
        public static double calculateAverageGPA(Student[] students)
        {
            if (students == null || students.Length == 0)
            {
                return 0;
            }

            double totalGpa = 0;
            int studentCount = 0;

            foreach (Student student in students)
            {
                if (student == null)
                {
                    continue;
                }

                totalGpa += student.getGpa();
                studentCount++;
            }

            return studentCount == 0 ? 0 : totalGpa / studentCount;
        }

        // Returns all course matches in input order; returns an empty array if none match.
        public static Student[] getStudentsByCourse(
            Student[] students,
            string course)
        {
            if (students == null || students.Length == 0 || course == null)
            {
                return Array.Empty<Student>();
            }

            List<Student> matchingStudents = new List<Student>();

            foreach (Student student in students)
            {
                if (student == null)
                {
                    continue;
                }

                if (string.Equals(
                    student.getC(),
                    course,
                    StringComparison.OrdinalIgnoreCase))
                {
                    matchingStudents.Add(student);
                }
            }

            return matchingStudents.ToArray();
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

        private static char ReadChar()
        {
            string value = ReadRequiredLine().Trim();

            if (value.Length == 0)
            {
                throw new FormatException("Gender cannot be empty.");
            }

            return value[0];
        }

        private static string FormatDouble(double value)
        {
            return value.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public class Student
    {
        private string name;
        private string rollNumber;
        private int age;
        private char gender;
        private string course;
        private int semester;
        private double gpa;

        public Student(
            string name,
            string rollNumber,
            int age,
            char gender,
            string course,
            int semester,
            double gpa)
        {
            this.name = name;
            this.rollNumber = rollNumber;
            this.age = age;
            this.gender = gender;
            this.course = course;
            this.semester = semester;
            this.gpa = gpa;
        }

        public string getN() => name;
        public void setN(string name) => this.name = name;

        public string getR() => rollNumber;
        public void setR(string rollNumber) => this.rollNumber = rollNumber;

        public int getA() => age;
        public void setA(int age) => this.age = age;

        public char getG() => gender;
        public void setG(char gender) => this.gender = gender;

        public string getC() => course;
        public void setC(string course) => this.course = course;

        public int getS() => semester;
        public void setS(int semester) => this.semester = semester;

        public double getGpa() => gpa;
        public void setGpa(double gpa) => this.gpa = gpa;
    }
}
