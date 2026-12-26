using System;
using System.Globalization;

namespace IPA42
{
    public class IPA42
    {
        private const int StudentCount = 2;
        private const int FacultyCount = 2;

        public static void Main(string[] args)
        {
            Student[] students = new Student[StudentCount];

            for (int i = 0; i < students.Length; i++)
            {
                string firstName = ReadRequiredLine();
                string lastName = ReadRequiredLine();
                int age = ReadInt();
                char gender = ReadChar();
                string rollNumber = ReadRequiredLine();
                string course = ReadRequiredLine();
                int semester = ReadInt();
                double gpa = ReadDouble();

                students[i] = new Student(
                    firstName,
                    lastName,
                    age,
                    gender,
                    rollNumber,
                    course,
                    semester,
                    gpa);
            }

            Faculty[] facultyMembers = new Faculty[FacultyCount];

            for (int i = 0; i < facultyMembers.Length; i++)
            {
                string firstName = ReadRequiredLine();
                string lastName = ReadRequiredLine();
                int age = ReadInt();
                char gender = ReadChar();
                string employeeId = ReadRequiredLine();
                string department = ReadRequiredLine();
                string designation = ReadRequiredLine();
                double salary = ReadDouble();

                facultyMembers[i] = new Faculty(
                    firstName,
                    lastName,
                    age,
                    gender,
                    employeeId,
                    department,
                    designation,
                    salary);
            }

            Student highestGpaStudent = findHighestGPAStudent(students);

            if (highestGpaStudent != null)
            {
                Console.WriteLine(highestGpaStudent.getRoll());
                Console.WriteLine(highestGpaStudent.getCourse());
                Console.WriteLine(FormatDouble(highestGpaStudent.getGpa()));
            }
            else
            {
                Console.WriteLine("Sorry - No student is available");
            }

            Faculty highestPaidFaculty = findHighestPaidFaculty(facultyMembers);

            if (highestPaidFaculty != null)
            {
                Console.WriteLine(highestPaidFaculty.getId());
                Console.WriteLine(highestPaidFaculty.getDept());
                Console.WriteLine(FormatDouble(highestPaidFaculty.getSal()));
            }
            else
            {
                Console.WriteLine("Sorry - No faculty is available");
            }
        }

        // Returns the first student with the highest GPA.
        // Returns null for a null/empty array or when there is no non-null student.
        public static Student findHighestGPAStudent(Student[] students)
        {
            if (students == null || students.Length == 0)
            {
                return null;
            }

            Student highest = null;

            foreach (Student student in students)
            {
                if (student == null)
                {
                    continue;
                }

                if (highest == null || student.getGpa() > highest.getGpa())
                {
                    highest = student;
                }
            }

            return highest;
        }

        // Returns the first faculty member with the highest salary.
        // Returns null for a null/empty array or when there is no non-null faculty member.
        public static Faculty findHighestPaidFaculty(Faculty[] facultyMembers)
        {
            if (facultyMembers == null || facultyMembers.Length == 0)
            {
                return null;
            }

            Faculty highest = null;

            foreach (Faculty faculty in facultyMembers)
            {
                if (faculty == null)
                {
                    continue;
                }

                if (highest == null || faculty.getSal() > highest.getSal())
                {
                    highest = faculty;
                }
            }

            return highest;
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException(
                    "Unexpected end of input.");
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

            // The Java source uses charAt(0), so use the first character.
            return value[0];
        }

        private static string FormatDouble(double value)
        {
            // Preserve the decimal place used by Java's double output (e.g. 3.9, 100000.0).
            return value.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public class Person
    {
        private string firstName;
        private string lastName;
        private int age;
        private char gender;

        public Person(string firstName, string lastName, int age, char gender)
        {
            this.firstName = firstName;
            this.lastName = lastName;
            this.age = age;
            this.gender = gender;
        }

        public string getFn()
        {
            return firstName;
        }

        public void setFn(string firstName)
        {
            this.firstName = firstName;
        }

        public string getLn()
        {
            return lastName;
        }

        public void setLn(string lastName)
        {
            this.lastName = lastName;
        }

        public int getAge()
        {
            return age;
        }

        public void setAge(int age)
        {
            this.age = age;
        }

        public char getGen()
        {
            return gender;
        }

        public void setGen(char gender)
        {
            this.gender = gender;
        }
    }

    public class Student : Person
    {
        private string roll;
        private string course;
        private int semester;
        private double gpa;

        public Student(
            string firstName,
            string lastName,
            int age,
            char gender,
            string roll,
            string course,
            int semester,
            double gpa)
            : base(firstName, lastName, age, gender)
        {
            this.roll = roll;
            this.course = course;
            this.semester = semester;
            this.gpa = gpa;
        }

        public string getRoll()
        {
            return roll;
        }

        public void setRoll(string roll)
        {
            this.roll = roll;
        }

        public string getCourse()
        {
            return course;
        }

        public void setCourse(string course)
        {
            this.course = course;
        }

        public int getSem()
        {
            return semester;
        }

        public void setSem(int semester)
        {
            this.semester = semester;
        }

        public double getGpa()
        {
            return gpa;
        }

        public void setGpa(double gpa)
        {
            this.gpa = gpa;
        }
    }

    public class Faculty : Person
    {
        private string id;
        private string department;
        private string designation;
        private double salary;

        public Faculty(
            string firstName,
            string lastName,
            int age,
            char gender,
            string id,
            string department,
            string designation,
            double salary)
            : base(firstName, lastName, age, gender)
        {
            this.id = id;
            this.department = department;
            this.designation = designation;
            this.salary = salary;
        }

        public string getId()
        {
            return id;
        }

        public void setId(string id)
        {
            this.id = id;
        }

        public string getDept()
        {
            return department;
        }

        public void setDept(string department)
        {
            this.department = department;
        }

        public string getDes()
        {
            return designation;
        }

        public void setDes(string designation)
        {
            this.designation = designation;
        }

        public double getSal()
        {
            return salary;
        }

        public void setSal(double salary)
        {
            this.salary = salary;
        }
    }
}
