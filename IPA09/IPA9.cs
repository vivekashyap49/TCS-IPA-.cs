using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA9
{
    public class Solution
    {
        private const int BookCount = 4;

        public static void Main(string[] args)
        {
            Book[] books = new Book[BookCount];

            for (int i = 0; i < books.Length; i++)
            {
                int id = ReadInt();
                int pages = ReadInt();
                string title = ReadRequiredLine();
                string author = ReadRequiredLine();
                double price = ReadDouble();

                books[i] = new Book(id, pages, title, author, price);
            }

            string requestedTitle = ReadRequiredLine();

            Book[] maximumPriceBooks = findBookWithMaximumPrice(books);

            if (maximumPriceBooks != null)
            {
                foreach (Book book in maximumPriceBooks)
                {
                    Console.WriteLine(book.Id + " " + book.Title);
                }
            }
            else
            {
                Console.WriteLine("No Book found with mentioned attribute.");
            }

            Book searchedBook = searchBookByTitle(books, requestedTitle);

            if (searchedBook != null)
            {
                Console.WriteLine(searchedBook.Id);
                Console.WriteLine(searchedBook.Pages);
            }
            else
            {
                Console.WriteLine("No Book found with mentioned attribute.");
            }
        }

        /// <summary>
        /// Returns every book whose price equals the maximum price.
        /// Returning all ties matches the supplied sample output.
        /// </summary>
        public static Book[] findBookWithMaximumPrice(Book[] books)
        {
            if (books == null || books.Length == 0)
            {
                return null;
            }

            double maximumPrice = double.NegativeInfinity;

            foreach (Book book in books)
            {
                if (book != null && book.Price > maximumPrice)
                {
                    maximumPrice = book.Price;
                }
            }

            List<Book> maximumPriceBooks = new List<Book>();

            foreach (Book book in books)
            {
                if (book != null && book.Price == maximumPrice)
                {
                    maximumPriceBooks.Add(book);
                }
            }

            return maximumPriceBooks.Count > 0
                ? maximumPriceBooks.ToArray()
                : null;
        }

        /// <summary>
        /// Finds the first book with an exact, case-sensitive title match.
        /// </summary>
        public static Book searchBookByTitle(Book[] books, string title)
        {
            if (books == null || string.IsNullOrEmpty(title))
            {
                return null;
            }

            foreach (Book book in books)
            {
                if (book != null &&
                    string.Equals(book.Title, title, StringComparison.Ordinal))
                {
                    return book;
                }
            }

            return null;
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
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }

    public class Book
    {
        private int id;
        private int pages;
        private string title;
        private string author;
        private double price;

        public Book(int id, int pages, string title, string author, double price)
        {
            this.id = id;
            this.pages = pages;
            this.title = title;
            this.author = author;
            this.price = price;
        }

        public int Id
        {
            get { return id; }
            set { id = value; }
        }

        public int Pages
        {
            get { return pages; }
            set { pages = value; }
        }

        public string Title
        {
            get { return title; }
            set { title = value; }
        }

        public string Author
        {
            get { return author; }
            set { author = value; }
        }

        public double Price
        {
            get { return price; }
            set { price = value; }
        }
    }
}
