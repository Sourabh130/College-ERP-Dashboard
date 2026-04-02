package college;

import java.util.List;

public interface LibraryDAO {
    void issueBook(Book book);
    List<Book> getAllBooks();
}