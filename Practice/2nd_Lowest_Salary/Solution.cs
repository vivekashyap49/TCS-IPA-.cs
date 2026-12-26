using System;
using System.Globalization;
using System.Linq;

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

            Employee[] secondLowest =
                getEmployeeWithSecondLowestSalary(employees);

            if (secondLowest == null)
            {
                Console.WriteLine("Null");
            }
            else
            {
                foreach (Employee employee in secondLowest)
                {
                    Console.WriteLine(employee.getId() + "#" + employee.getName());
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
            if (employees == null)
            {
                return null;
            }

            double[] distinctSalaries = employees
                .Where(employee => employee != null)
                .Select(employee => employee.getSalary())
                .Distinct()
                .OrderBy(salary => salary)
                .Take(2)
                .ToArray();

            // There is no second-lowest salary when fewer than two distinct
            // salary values exist.
            if (distinctSalaries.Length < 2)
            {
                return null;
            }

            double secondLowestSalary = distinctSalaries[1];

            // Preserve original employee order and return every employee
            // earning the second-lowest distinct salary.
            return employees
                .Where(employee =>
                    employee != null &&
                    employee.getSalary() == secondLowestSalary)
                .ToArray();
        }

        public static int countEmployeesBasedOnAge(Employee[] employees, int requestedAge)
        {
            if (employees == null)
            {
                return 0;
            }

            return employees.Count(employee =>
                employee != null && employee.getAge() == requestedAge);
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