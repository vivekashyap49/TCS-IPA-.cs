using System;
using System.Globalization;
using System.Linq;

namespace IPA30
{
    public class DocsWithOddPagesByAssId
    {
        private const int DocumentCount = 4;

        public static void Main(string[] args)
        {
            Document[] documents = new Document[DocumentCount];

            for (int i = 0; i < documents.Length; i++)
            {
                int id = ReadInt();
                string title = ReadRequiredLine();
                string folderName = ReadRequiredLine();
                int pages = ReadInt();

                documents[i] = new Document(id, title, folderName, pages);
            }

            Document[] oddPageDocuments = docsWithOddPages(documents);

            if (oddPageDocuments == null)
            {
                Console.WriteLine("All pages are even");
                return;
            }

            foreach (Document document in oddPageDocuments)
            {
                Console.WriteLine(
                    $"{document.getId()} {document.getTitle()} " +
                    $"{document.getFolderName()} {document.getPages()}");
            }
        }

        // Returns all documents with odd page counts, sorted by ID ascending.
        // Returns null when every document has an even page count.
        public static Document[] docsWithOddPages(Document[] documents)
        {
            if (documents == null)
            {
                return null;
            }

            Document[] result = documents
                .Where(document => document != null && document.getPages() % 2 != 0)
                .OrderBy(document => document.getId())
                .ToArray();

            return result.Length == 0 ? null : result;
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }

    public class Document
    {
        private int id;
        private string title;
        private string folderName;
        private int pages;

        public Document(int id, string title, string folderName, int pages)
        {
            this.id = id;
            this.title = title;
            this.folderName = folderName;
            this.pages = pages;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getTitle() { return title; }
        public void setTitle(string value) { title = value; }

        public string getFolderName() { return folderName; }
        public void setFolderName(string value) { folderName = value; }

        public int getPages() { return pages; }
        public void setPages(int value) { pages = value; }
    }
}