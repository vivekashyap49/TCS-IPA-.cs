using System;
using System.Collections.Generic;
using System.Globalization;

namespace Practice_2nd_Lowest_Salary_Solution
{
    public class Solution
    {
        public static void Main(string[] args)
        {
            int employeeCount = ReadIntLine();
            if (employeeCount < 0)
            {
                Console.WriteLine("Invalid employee count");
                return;
            }

            Employee[] employees = new Employee[employeeCount];

            for (int i = 0; i < employeeCount; i++)
            {
                int id = ReadIntLine();
                string name = Console.ReadLine() ?? string.Empty;
                int age = ReadIntLine();
                string genderText = Console.ReadLine() ?? string.Empty;
                char gender = genderText.Length == 0 ? '\0' : genderText[0];
                double salary = ReadDoubleLine();

                employees[i] = new Employee(id, name, age, gender, salary);
            }

            int requestedAge = ReadIntLine();

            Employee[] secondLowestEmployees =
                getEmployeeWithSecondLowestSalary(employees);

            if (secondLowestEmployees == null)
            {
                Console.WriteLine("Null");
            }
            else
            {
                foreach (Employee employee in secondLowestEmployees)
                {
                    Console.WriteLine(
                        employee.getId() + "#" + employee.getName());
                }
            }

            int ageCount = countEmployeesBasedOnAge(employees, requestedAge);
            Console.WriteLine(
                ageCount > 0
                    ? ageCount.ToString(CultureInfo.InvariantCulture)
                    : "No employee found for the given age");
        }

        public static Employee[] getEmployeeWithSecondLowestSalary(Employee[] employees)
        {
            if (employees == null || employees.Length < 2)
            {
                return null;
            }

            bool hasLowestSalary = false;
            bool hasSecondLowestSalary = false;
            double lowestSalary = 0;
            double secondLowestSalary = 0;

            // Find the two lowest DISTINCT salary values in one pass.
            // The input array is never sorted or otherwise modified.
            foreach (Employee employee in employees)
            {
                if (employee == null || double.IsNaN(employee.getSalary()))
                {
                    continue;
                }

                double salary = employee.getSalary();

                if (!hasLowestSalary || salary < lowestSalary)
                {
                    secondLowestSalary = lowestSalary;
                    hasSecondLowestSalary = hasLowestSalary;

                    lowestSalary = salary;
                    hasLowestSalary = true;
                }
                else if (salary > lowestSalary &&
                         (!hasSecondLowestSalary || salary < secondLowestSalary))
                {
                    secondLowestSalary = salary;
                    hasSecondLowestSalary = true;
                }
            }

            // There is no second-lowest DISTINCT salary if every valid
            // employee has the same salary (or fewer than two are valid).
            if (!hasSecondLowestSalary)
            {
                return null;
            }

            // Return every employee at the second-lowest distinct salary.
            // Iterating over the original array preserves input order.
            List<Employee> result = new List<Employee>();

            foreach (Employee employee in employees)
            {
                if (employee != null &&
                    employee.getSalary() == secondLowestSalary)
                {
                    result.Add(employee);
                }
            }

            return result.Count > 0 ? result.ToArray() : null;
        }

        public static int countEmployeesBasedOnAge(Employee[] employees, int requestedAge)
        {
            if (employees == null)
            {
                return 0;
            }

            int count = 0;

            foreach (Employee employee in employees)
            {
                if (employee != null && employee.getAge() == requestedAge)
                {
                    count++;
                }
            }

            return count;
        }

        private static int ReadIntLine()
        {
            string value = Console.ReadLine();
            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return int.Parse(
                value.Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static double ReadDoubleLine()
        {
            string value = Console.ReadLine();
            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return double.Parse(
                value.Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }

    public class Employee
    {
        private int id;
        private string name;
        private int age;
        private char gender;
        private double salary;

        public Employee(int id, string name, int age, char gender, double salary)
        {
            this.id = id;
            this.name = name;
            this.age = age;
            this.gender = gender;
            this.salary = salary;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getName() { return name; }
        public void setName(string value) { name = value; }

        public int getAge() { return age; }
        public void setAge(int value) { age = value; }

        public char getGender() { return gender; }
        public void setGender(char value) { gender = value; }

        public double getSalary() { return salary; }
        public void setSalary(double value) { salary = value; }
    }
}
