using System;

class Program
{
    static void Main(string[] args)
    {
        // Question 1
       

        string[] fruits = {
            "Apple", "Banana", "Orange",
            "Mango", "Grapes", "Strawberry"
        };

        for (int i = 0; i < fruits.Length; i++)
        {
            Console.WriteLine("Index " + i + ": " + fruits[i]);
        }

        Console.WriteLine("Total number of fruits: " + fruits.Length);


        // Question 2
        Console.WriteLine("\nQuestion 2:");

        int[] numbers = new int[5];

        Console.WriteLine("Enter 5 integers:");

        for (int i = 0; i < numbers.Length; i++)
        {
            numbers[i] = Convert.ToInt32(Console.ReadLine());
        }

        Console.Write("Original array: ");

        for (int i = 0; i < numbers.Length; i++)
        {
            Console.Write(numbers[i] + " ");
        }

        Array.Reverse(numbers);

        Console.WriteLine();
        Console.Write("Reversed array: ");

        for (int i = 0; i < numbers.Length; i++)
        {
            Console.Write(numbers[i] + " ");
        }


        // Question 3
  

        string[] colors = {
            "Red", "Blue", "Rose",
            "Green", "red", "Yellow"
        };

        int count = 0;

        for (int i = 0; i < colors.Length; i++)
        {
            if (colors[i].StartsWith("R", StringComparison.OrdinalIgnoreCase))
            {
                count++;
            }
        }

        Console.WriteLine("Colors starting with R: " + count);


        // Question 4
        

        int[] arr = new int[5];

        Console.WriteLine("Enter 5 numbers:");

        for (int i = 0; i < arr.Length; i++)
        {
            arr[i] = Convert.ToInt32(Console.ReadLine());
        }

        int sum = 0;

        for (int i = 0; i < arr.Length; i++)
        {
            sum += arr[i];
        }

        Array.Sort(arr);

        Console.WriteLine("Sum: " + sum);
        Console.WriteLine("Min: " + arr[0]);
        Console.WriteLine("Max: " + arr[arr.Length - 1]);

        Console.Write("Sorted array: ");

        for (int i = 0; i < arr.Length; i++)
        {
            Console.Write(arr[i] + " ");
        }

        double average = (double)sum / arr.Length;

        Console.WriteLine();
        Console.WriteLine("Average: " + average);
    }
}