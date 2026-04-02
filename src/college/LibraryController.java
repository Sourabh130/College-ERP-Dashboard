package college;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/library")
public class LibraryController extends HttpServlet {
    private LibraryDAO libraryDao;

    public void init() {
        libraryDao = new LibraryDAOImpl();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Book> listBooks = libraryDao.getAllBooks();

        request.setAttribute("listBooks", listBooks);

        RequestDispatcher dispatcher = request.getRequestDispatcher("library-section.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String title = request.getParameter("book_title");
        String author = request.getParameter("author");
        int studentId = Integer.parseInt(request.getParameter("student_id"));

        Book newBook = new Book(0, title, author, "Issued", studentId, "");
        libraryDao.issueBook(newBook);

        response.sendRedirect("library");
    }
}