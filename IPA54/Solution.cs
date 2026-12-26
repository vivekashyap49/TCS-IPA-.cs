using System;
using System.Globalization;

namespace IPA54
{
    public class Solution
    {
        private const int CourseCount = 4;

        public static void Main(string[] args)
        {
            Course[] courses = new Course[CourseCount];

            for (int i = 0; i < courses.Length; i++)
            {
                int courseId = ReadInt();
                string courseName = ReadRequiredLine();
                double courseRating = ReadDouble();
                string mode = ReadRequiredLine();
                bool haveCertificate = bool.Parse(ReadRequiredLine().Trim());

                courses[i] = new Course(
                    courseId,
                    courseName,
                    courseRating,
                    mode,
                    haveCertificate);
            }

            double minimumRating = ReadDouble();
            string requestedMode = ReadRequiredLine();

            int count = CountCourse(courses, requestedMode, minimumRating);

            Console.WriteLine(
                count > 0
                    ? count.ToString(CultureInfo.InvariantCulture)
                    : "No course found");
        }

        // Counts courses that satisfy all three conditions:
        // certificate available, rating >= minimumRating, and mode matches.
        public static int CountCourse(
            Course[] courses,
            string requestedMode,
            double minimumRating)
        {
            if (courses == null ||
                courses.Length == 0 ||
                requestedMode == null)
            {
                return 0;
            }

            int count = 0;

            foreach (Course course in courses)
            {
                if (course == null)
                {
                    continue;
                }

                bool hasRequestedMode = string.Equals(
                    course.Mode,
                    requestedMode,
                    StringComparison.OrdinalIgnoreCase);

                if (course.HaveCertificate &&
                    course.CourseRating >= minimumRating &&
                    hasRequestedMode)
                {
                    count++;
                }
            }

            return count;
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
    }

    public class Course
    {
        public int CourseId { get; set; }
        public string CourseName { get; set; }
        public double CourseRating { get; set; }
        public string Mode { get; set; }
        public bool HaveCertificate { get; set; }

        public Course(
            int courseId,
            string courseName,
            double courseRating,
            string mode,
            bool haveCertificate)
        {
            CourseId = courseId;
            CourseName = courseName;
            CourseRating = courseRating;
            Mode = mode;
            HaveCertificate = haveCertificate;
        }
    }
}
