package college;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/fees")
public class FeeController extends HttpServlet {
    private FeeDAO feeDao;

    public void init() {
        feeDao = new FeeDAOImpl();
    }

    // Handles displaying the page
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Fee> listFees = feeDao.getAllFees();
        request.setAttribute("listFees", listFees);
        RequestDispatcher dispatcher = request.getRequestDispatcher("fees-section.jsp");
        dispatcher.forward(request, response);
    }

    // Handles saving a new fee payment
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int studentId = Integer.parseInt(request.getParameter("student_id"));
        double totalAmount = Double.parseDouble(request.getParameter("total_amount"));
        double amountPaid = Double.parseDouble(request.getParameter("amount_paid"));

        String status = (amountPaid >= totalAmount) ? "Paid" : "Pending";

        Fee newFee = new Fee(0, studentId, "", totalAmount, amountPaid, status);
        feeDao.addFeeRecord(newFee);

        response.sendRedirect("fees"); // Refresh the page
    }
}