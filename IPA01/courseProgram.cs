using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA01
{
    /// <summary>
    /// Represents one course and its quiz and hands-on details.
    /// Auto-properties provide the private backing fields with public
    /// getter/setter access required by the question.
    /// </summary>
    internal sealed class Course
    {
        public int CourseId { get; set; }
        public string CourseName { get; set; }
        public string CourseAdmin { get; set; }
        public int Quiz { get; set; }
        public int HandsOn { get; set; }

        public Course(int courseId, string courseName, string courseAdmin, int quiz, int handsOn)
        {
            CourseId = courseId;
            CourseName = courseName;
            CourseAdmin = courseAdmin;
            Quiz = quiz;
            HandsOn = handsOn;
        }
    }

    internal static class CourseProgram
    {
        private const int CourseCount = 4;

        public static void Main()
        {
            Course[] courses = new Course[CourseCount];

            // Read each course in the same field order as the IPA question.
            for (int i = 0; i < CourseCount; i++)
            {
                int courseId = ReadInt();
                string courseName = ReadRequiredLine();
                string courseAdmin = ReadRequiredLine();
                int quiz = ReadInt();
                int handsOn = ReadInt();

                courses[i] = new Course(courseId, courseName, courseAdmin, quiz, handsOn);
            }

            string requestedAdmin = ReadRequiredLine();
            int handsOnLimit = ReadInt();

            int averageQuiz = FindAvgOfQuizByAdmin(courses, requestedAdmin);

            if (averageQuiz != 0)
            {
                Console.WriteLine(averageQuiz);
            }
            else
            {
                Console.WriteLine("No Course found");
            }

            Course[] sortedCourses = SortCourseByHandsOn(courses, handsOnLimit);

            if (sortedCourses == null)
            {
                Console.WriteLine("No Course found with mentioned attributes.");
            }
            else
            {
                foreach (Course course in sortedCourses)
                {
                    Console.WriteLine(course.CourseName);
                }
            }
        }

        /// <summary>
        /// Returns the integer average of quiz values for the requested admin.
        /// The comparison is case-insensitive, as in the original question.
        /// Returns 0 when no course belongs to that admin.
        /// </summary>
        public static int FindAvgOfQuizByAdmin(Course[] courses, string adminName)
        {
            long totalQuiz = 0;
            int matchingCourseCount = 0;

            foreach (Course course in courses)
            {
                if (string.Equals(
                    course.CourseAdmin,
                    adminName,
                    StringComparison.OrdinalIgnoreCase))
                {
                    totalQuiz += course.Quiz;
                    matchingCourseCount++;
                }
            }

            if (matchingCourseCount == 0)
            {
                return 0;
            }

            // Integer division is intentional because the question asks for an int.
            return (int)(totalQuiz / matchingCourseCount);
        }

        /// <summary>
        /// Returns courses whose HandsOn value is strictly less than the limit,
        /// sorted in ascending order. Returns null when no course qualifies.
        /// Bubble sort is stable, so courses with equal HandsOn values retain
        /// their original input order.
        /// </summary>
        public static Course[] SortCourseByHandsOn(Course[] courses, int handsOnLimit)
        {
            List<Course> matchingCourses = new List<Course>();

            foreach (Course course in courses)
            {
                if (course.HandsOn < handsOnLimit)
                {
                    matchingCourses.Add(course);
                }
            }

            if (matchingCourses.Count == 0)
            {
                return null;
            }

            // Stable bubble sort in ascending HandsOn order.
            for (int i = 0; i < matchingCourses.Count - 1; i++)
            {
                for (int j = 0; j < matchingCourses.Count - i - 1; j++)
                {
                    if (matchingCourses[j].HandsOn > matchingCourses[j + 1].HandsOn)
                    {
                        Course temporary = matchingCourses[j];
                        matchingCourses[j] = matchingCourses[j + 1];
                        matchingCourses[j + 1] = temporary;
                    }
                }
            }

            return matchingCourses.ToArray();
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
    }
}
