using System;
using System.Globalization;

namespace IPA53
{
    public class Solution
    {
        private const int CourseCount = 4;

        public static void Main(string[] args)
        {
            Course[] courses = new Course[CourseCount];

            for (int i = 0; i < courses.Length; i++)
            {
                string courseName = ReadRequiredLine();
                int courseNumber = ReadInt();
                string mode = ReadRequiredLine();
                bool sharedata = bool.Parse(ReadRequiredLine().Trim());

                courses[i] = new Course(
                    courseName,
                    courseNumber,
                    mode,
                    sharedata);
            }

            string requestedCourseName = ReadRequiredLine();
            string status = findCourseStatus(courses, requestedCourseName);

            Console.WriteLine(status ?? "No course found");
        }

        // Finds a course by name without considering letter case.
        // Returns null when the requested course does not exist.
        public static string findCourseStatus(
            Course[] courses,
            string requestedCourseName)
        {
            if (courses == null ||
                courses.Length == 0 ||
                requestedCourseName == null)
            {
                return null;
            }

            foreach (Course course in courses)
            {
                if (course == null)
                {
                    continue;
                }

                if (!string.Equals(
                    course.CourseName,
                    requestedCourseName,
                    StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                if (course.CourseNumber >= 1000)
                {
                    return "High";
                }

                if (course.CourseNumber >= 500)
                {
                    return "Medium";
                }

                return "Low";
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

    public class Course
    {
        public string CourseName { get; set; }
        public int CourseNumber { get; set; }
        public string Mode { get; set; }
        public bool Sharedata { get; set; }

        public Course(
            string courseName,
            int courseNumber,
            string mode,
            bool sharedata)
        {
            CourseName = courseName;
            CourseNumber = courseNumber;
            Mode = mode;
            Sharedata = sharedata;
        }
    }
}
