package college;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LibraryDAOImpl implements LibraryDAO {

    @Override
    public void issueBook(Book book) {
        String sql = "INSERT INTO library (book_title, author, status, student_id) VALUES (?,?,?,?)";

        try (Connection conn = DatabaseConfig.establishConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, book.getTitle());
            pstmt.setString(2, book.getAuthor());
            pstmt.setString(3, book.getStatus());
            pstmt.setInt(4, book.getStudentId());

            pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Book> getAllBooks() {
        List<Book> bookList = new ArrayList<>();
        String sql = "SELECT l.*, s.name FROM library l JOIN students s ON l.student_id = s.id";

        try (Connection conn = DatabaseConfig.establishConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Book b = new Book();
                b.setId(rs.getInt("id"));
                b.setTitle(rs.getString("book_title"));
                b.setAuthor(rs.getString("author"));
                b.setStatus(rs.getString("status"));
                b.setStudentId(rs.getInt("student_id"));
                b.setStudentName(rs.getString("name")); // Grabbed from the JOIN

                bookList.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bookList;
    }
}