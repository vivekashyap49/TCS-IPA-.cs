using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
namespace Practice_Company_Employee_Answer
{

public class Answer {
    public static void Main(string[] args) {
        Scanner sc = new Scanner();
        Console.Write("Enter company name: ");
        string cn = sc.nextLine();
        Console.Write("Enter number of employees: ");
        int num = sc.nextInt();sc.nextLine();
        if (num < 0) { Console.WriteLine("Invalid employee count"); return; }
        Employee[] emp = new Employee[num];
        Console.WriteLine("Enter employee details: ");
        for (int i = 0; i < emp.Length; i++) {
            Console.WriteLine("Employee "+(i+1)+":");

            Console.Write("Enter id: ");
            int a = sc.nextInt();sc.nextLine();

            Console.Write("Enter name: ");
            string b = sc.nextLine();

            Console.Write("Enter designation: ");
            string c = sc.nextLine();

            Console.Write("Enter salary: ");
            double d = sc.nextDouble();sc.nextLine();

            emp[i] = new Employee(a,b,c,d);
        }
        Company com = new Company(cn,emp,num);
    
        Console.WriteLine("Average Salary : "+com.getAverageSalary(emp));
        Console.WriteLine("Max Salary : "+com.getMaxSalary(emp));

        Console.Write("Enployee with Designation: ");
        string desi = sc.nextLine();
        Employee[] ans = com.getEmployeesByDesignation(emp,desi);
        if(ans!=null)
        {
            for (int i = 0; i < ans.Length; i++) {
                Console.WriteLine("ID: "+ans[i].getId()+", Name: "+ans[i].getName()+", Designation: "+ans[i].getDes()+", Salary: "+ans[i].getSalary());
            }
        }
    }
}

class Employee
{
    private int id;
    private string name;
    private string des;
    private double salary;
    public Employee(int id, string name, string des, double salary) {
        this.id = id;
        this.name = name;
        this.des = des;
        this.salary = salary;
    }
    
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public string getName() {
        return name;
    }

    public void setName(string name) {
        this.name = name;
    }

    public string getDes() {
        return des;
    }
    public void setDes(string des) {
        this.des = des;
    }
    public double getSalary() {
        return salary;
    }
    public void setSalary(double salary) {
        this.salary = salary;
    }
}

class Company
{
    private string comName;
    private Employee[] emp;
    private int numEmp;
    public Company(string comName, Employee[] emp, int numEmp) {
        this.comName = comName;
        this.emp = emp;
        this.numEmp = numEmp;
    }
    public double getAverageSalary(Employee[] e)
    {
        if (e == null || e.Length == 0)
        {
            return 0;
        }

        double sum = 0;
        int count = 0;

        foreach (Employee employee in e)
        {
            if (employee != null)
            {
                sum += employee.getSalary();
                count++;
            }
        }

        return count == 0 ? 0 : sum / count;
    }

    public double getMaxSalary(Employee[] e)
    {
        if (e == null || e.Length == 0)
        {
            return 0;
        }

        bool found = false;
        double maximum = double.NegativeInfinity;

        foreach (Employee employee in e)
        {
            if (employee == null)
            {
                continue;
            }

            if (!found || employee.getSalary() > maximum)
            {
                maximum = employee.getSalary();
                found = true;
            }
        }

        return found ? maximum : 0;
    }

    public Employee[] getEmployeesByDesignation(Employee[]e,string d)
    {
        Employee[] emp = new Employee[0];
        for (int i = 0; i < e.Length; i++) {
            if(string.Equals(e[i].getDes(), d, StringComparison.OrdinalIgnoreCase))
            {
                emp = JavaCompat.CopyOf(emp,emp.Length+1);
                emp[emp.Length-1] = e[i];
            }
        }
        if(emp.Length>0)
        {
            return emp;
        }
        return null;
    }
}

internal class Scanner { private readonly string input=Console.In.ReadToEnd(); private int position=0; private void Skip(){while(position<input.Length&&char.IsWhiteSpace(input[position]))position++;} public string next(){Skip();int st=position;while(position<input.Length&&!char.IsWhiteSpace(input[position]))position++;return input.Substring(st,position-st);} public string nextLine(){if(position>=input.Length)return "";if(input[position]=='\r'||input[position]=='\n'){if(input[position++]=='\r'&&position<input.Length&&input[position]=='\n')position++;else if(position<input.Length&&input[position]=='\n')position++;return "";}int st=position;while(position<input.Length&&input[position]!='\r'&&input[position]!='\n')position++;string v=input.Substring(st,position-st);if(position<input.Length&&input[position]=='\r')position++;if(position<input.Length&&input[position]=='\n')position++;return v;} public int nextInt()=>int.Parse(next(),CultureInfo.InvariantCulture); public long nextLong()=>long.Parse(next(),CultureInfo.InvariantCulture); public double nextDouble()=>double.Parse(next(),CultureInfo.InvariantCulture); public bool nextBoolean()=>bool.Parse(next()); public void close(){} }
internal static class JavaCompat { public static T[] CopyOf<T>(T[] a,int n){Array.Resize(ref a,n);return a;} public static string JoinArray<T>(T[] a)=>"["+string.Join(", ",a)+"]"; public static string Format(string f,params object[] a)=>Fmt(f,a); public static void Printf(string f,params object[] a)=>Console.Write(Fmt(f,a)); private static string Fmt(string f,object[] a){int i=0;return Regex.Replace(f,@"%([-#+ 0,(]*\d*(?:\.\d+)?[a-zA-Z%])",m=>{string z=m.Value;if(z=="%%")return "%";if(z=="%n")return Environment.NewLine;if(i>=a.Length)return z;object v=a[i++];char c=z[z.Length-1];if(c=='d'||c=='i')return Convert.ToInt64(v,CultureInfo.InvariantCulture).ToString(CultureInfo.InvariantCulture);if(c=='f'||c=='F'){Match p=Regex.Match(z,@"\.(\d+)");int n=p.Success?int.Parse(p.Groups[1].Value):6;return Convert.ToDouble(v,CultureInfo.InvariantCulture).ToString("F"+n,CultureInfo.InvariantCulture);}return Convert.ToString(v,CultureInfo.InvariantCulture);});} }

}
