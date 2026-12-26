using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA52
{
    public class Solution
    {
        private const int EmployeeCount = 5;

        public static void Main(string[] args)
        {
            Employee[] employees = new Employee[EmployeeCount];

            for (int i = 0; i < employees.Length; i++)
            {
                int empId = ReadInt();
                string empName = ReadRequiredLine();
                string dept = ReadRequiredLine();
                int rating = ReadInt();
                int salary = ReadInt();

                employees[i] = new Employee(
                    empId,
                    empName,
                    dept,
                    rating,
                    salary);
            }

            int requestedSalary = ReadInt();
            string requestedDepartment = ReadRequiredLine();

            string[] departments = findDept(employees, requestedSalary);

            if (departments == null)
            {
                Console.WriteLine("No Department found");
            }
            else
            {
                Console.WriteLine(string.Join(", ", departments));
            }

            // The standard interpretation is the second-highest DISTINCT salary.
            // Use findSecondHighestSalaryIncludingDuplicates instead if duplicate
            // salaries should count as separate employee rankings.
            int secondHighestSalary = findSecondHighestSalary(
                employees,
                requestedDepartment);

            if (secondHighestSalary == 0)
            {
                Console.WriteLine("No data found");
            }
            else
            {
                Console.WriteLine(
                    secondHighestSalary.ToString(CultureInfo.InvariantCulture));
            }
        }

        // Returns departments of employees whose salary equals the requested
        // salary and whose rating is at least 3. Input order and duplicates
        // are preserved.
        public static string[] findDept(
            Employee[] employees,
            int requestedSalary)
        {
            if (employees == null || employees.Length == 0)
            {
                return null;
            }

            List<string> departments = new List<string>();

            foreach (Employee employee in employees)
            {
                if (employee == null)
                {
                    continue;
                }

                if (employee.Salary == requestedSalary &&
                    employee.Rating >= 3)
                {
                    departments.Add(employee.Dept);
                }
            }

            return departments.Count == 0
                ? null
                : departments.ToArray();
        }

        // Interpretation B: second-highest DISTINCT salary.
        // Example: [68000, 68000, 35000] returns 35000.
        public static int findSecondHighestSalary(
            Employee[] employees,
            string requestedDepartment)
        {
            if (employees == null ||
                employees.Length == 0 ||
                requestedDepartment == null)
            {
                return 0;
            }

            bool hasHighest = false;
            bool hasSecondHighest = false;
            int highest = 0;
            int secondHighest = 0;

            foreach (Employee employee in employees)
            {
                if (employee == null ||
                    !string.Equals(
                        employee.Dept,
                        requestedDepartment,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                int salary = employee.Salary;

                if (!hasHighest || salary > highest)
                {
                    if (hasHighest)
                    {
                        secondHighest = highest;
                        hasSecondHighest = true;
                    }

                    highest = salary;
                    hasHighest = true;
                }
                else if (salary < highest &&
                         (!hasSecondHighest || salary > secondHighest))
                {
                    secondHighest = salary;
                    hasSecondHighest = true;
                }
            }

            return hasSecondHighest ? secondHighest : 0;
        }

        // Interpretation A: duplicate salaries count as separate employee
        // rankings. Example: [68000, 68000, 35000] returns 68000.
        public static int findSecondHighestSalaryIncludingDuplicates(
            Employee[] employees,
            string requestedDepartment)
        {
            if (employees == null ||
                employees.Length == 0 ||
                requestedDepartment == null)
            {
                return 0;
            }

            bool hasHighest = false;
            bool hasSecondHighest = false;
            int highest = 0;
            int secondHighest = 0;

            foreach (Employee employee in employees)
            {
                if (employee == null ||
                    !string.Equals(
                        employee.Dept,
                        requestedDepartment,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                int salary = employee.Salary;

                if (!hasHighest || salary > highest)
                {
                    if (hasHighest)
                    {
                        secondHighest = highest;
                        hasSecondHighest = true;
                    }

                    highest = salary;
                    hasHighest = true;
                }
                else if (!hasSecondHighest || salary > secondHighest)
                {
                    secondHighest = salary;
                    hasSecondHighest = true;
                }
            }

            return hasSecondHighest ? secondHighest : 0;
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

    public class Employee
    {
        private int empId;
        private string empName;
        private string dept;
        private int rating;
        private int salary;

        public Employee(
            int empId,
            string empName,
            string dept,
            int rating,
            int salary)
        {
            this.empId = empId;
            this.empName = empName;
            this.dept = dept;
            this.rating = rating;
            this.salary = salary;
        }

        public int EmpId
        {
            get { return empId; }
            set { empId = value; }
        }

        public string EmpName
        {
            get { return empName; }
            set { empName = value; }
        }

        public string Dept
        {
            get { return dept; }
            set { dept = value; }
        }

        public int Rating
        {
            get { return rating; }
            set { rating = value; }
        }

        public int Salary
        {
            get { return salary; }
            set { salary = value; }
        }
    }
}
