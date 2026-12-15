using System;
using System.Collections.Generic;

class Program
{
    static void Main(string[] args)
    {
        // Part 1: Student Names (List + Strings)

        List<string> students = new List<string>();

        for (int i = 0; i < 5; i++)
        {
            Console.Write("Enter student name: ");

            string name = Console.ReadLine();

            name = name.Trim();

            name = name.ToUpper();

            students.Add(name);
        }

        // Part 2: Search Student

        Console.Write("Enter a name to search: ");

        string searchName = Console.ReadLine();

        searchName = searchName.Trim().ToUpper();

        if (students.Contains(searchName))
        {
            Console.WriteLine("Student Found");
        }
        else
        {
            Console.WriteLine("Student Not Found");
        }

        // Part 3: Remove Student

        Console.Write("Enter a name to remove: ");

        string removeName = Console.ReadLine();

        removeName = removeName.Trim().ToUpper();

        if (students.Contains(removeName))
        {
            students.Remove(removeName);

            Console.WriteLine("Student Removed");
        }
        else
        {
            Console.WriteLine("Student Not Found");
        }

        // Part 4: Sorting

        students.Sort();

        Console.WriteLine("\nSorted Students:");

        foreach (string student in students)
        {
            Console.WriteLine(student);
        }

        // Part 5: Skills Processing (Split + Array)

        Console.WriteLine("\nEnter skills (comma separated):");

        string input = Console.ReadLine();

        string[] skills = input.Split(',');

        Console.WriteLine("\nSkills:");

        foreach (string skill in skills)
        {
            Console.WriteLine(skill.Trim());
        }

        // Part 6: Grades System (2D Array)

        int[,] grades = new int[3, 3];

        for (int i = 0; i < 3; i++)
        {
            for (int j = 0; j < 3; j++)
            {
                Console.Write("Enter grade for student "
                    + (i + 1) + ", subject " + (j + 1) + ": ");

                grades[i, j] = int.Parse(Console.ReadLine());
            }
        }

        Console.WriteLine("\nGrades Matrix:");

        for (int i = 0; i < 3; i++)
        {
            for (int j = 0; j < 3; j++)
            {
                Console.Write(grades[i, j] + "\t");
            }

            Console.WriteLine();
        }

        // Modify one grade manually

        grades[0, 0] = 100;

        Console.WriteLine("\nAfter Modifying One Grade:");

        for (int i = 0; i < 3; i++)
        {
            for (int j = 0; j < 3; j++)
            {
                Console.Write(grades[i, j] + "\t");
            }

            Console.WriteLine();
        }

        // Part 7: String Comparison

        Console.Write("\nEnter admin password: ");

        string password = Console.ReadLine();

        if (password == "ADMIN123")
        {
            Console.WriteLine("Access Granted");
        }
        else
        {
            Console.WriteLine("Access Denied");
        }
    }
}
