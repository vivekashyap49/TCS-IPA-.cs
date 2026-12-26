using System;
using System.Globalization;
using System.Linq;

namespace Practice_SortBookByPrice
{
    public class SortBookByPrice
    {
        public static void Main(string[] args)
        {
            Book[] books = new Book[4];

            for (int i = 0; i < books.Length; i++)
            {
                if (!int.TryParse(Console.ReadLine(), NumberStyles.Integer,
                    CultureInfo.InvariantCulture, out int id))
                {
                    Console.WriteLine("Invalid book ID");
                    return;
                }

                string title = Console.ReadLine() ?? string.Empty;
                string author = Console.ReadLine() ?? string.Empty;

                if (!double.TryParse(Console.ReadLine(), NumberStyles.Float,
                    CultureInfo.InvariantCulture, out double price))
                {
                    Console.WriteLine("Invalid book price");
                    return;
                }

                books[i] = new Book(id, title, author, price);
            }

            Book[] sorted = sortBookByPrice(books);

            if (sorted == null)
            {
                return;
            }

            foreach (Book book in sorted)
            {
                Console.WriteLine(
                    book.getId() + " " +
                    book.getTitle() + " " +
                    book.getAuthor() + " " +
                    book.getPrice().ToString("0.0################", CultureInfo.InvariantCulture));
            }
        }

        public static Book[] sortBookByPrice(Book[] books)
        {
            if (books == null)
            {
                return null;
            }

            // OrderBy is stable, so books with equal prices keep input order.
            return books
                .Where(book => book != null)
                .OrderBy(book => book.getPrice())
                .ToArray();
        }
    }

    public class Book
    {
        private int id;
        private string title;
        private string author;
        private double price;

        public Book(int id, string title, string author, double price)
        {
            this.id = id;
            this.title = title;
            this.author = author;
            this.price = price;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getTitle() { return title; }
        public void setTitle(string value) { title = value; }

        public string getAuthor() { return author; }
        public void setAuthor(string value) { author = value; }

        public double getPrice() { return price; }
        public void setPrice(double value) { price = value; }
    }
}