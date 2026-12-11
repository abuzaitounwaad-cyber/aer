using System;

class Program
{
    static void Main(string[] args)
    {
        // Question 1
        string name;

        Console.Write("Enter your name: ");
        name = Console.ReadLine();

        Console.WriteLine("Your name is: " + name);


        // Question 2
        int age = 20;
        double price = 15.5;
        char grade = 'A';
        bool isLoggedIn = true;
        string Address = "Amman";
        double temperature = 25.5;

        Console.WriteLine("Age: " + age);
        Console.WriteLine("Price: " + price);
        Console.WriteLine("Grade: " + grade);
        Console.WriteLine("Is Logged In: " + isLoggedIn);
        Console.WriteLine("Address: " + Address);
        Console.WriteLine("Temperature: " + temperature);
    }
}
