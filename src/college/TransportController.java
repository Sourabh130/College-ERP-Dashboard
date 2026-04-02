package college;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/transport")
public class TransportController extends HttpServlet {
    private TransportDAO transportDao;

    public void init() {
        transportDao = new TransportDAOImpl();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Your DAO should use this SQL: SELECT t.*, s.name FROM transport t JOIN students s ON t.student_id = s.id
        List<Transport> listRoutes = transportDao.getAllAllocations();
        request.setAttribute("listRoutes", listRoutes);
        RequestDispatcher dispatcher = request.getRequestDispatcher("transport-section.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int studentId = Integer.parseInt(request.getParameter("student_id"));
        String routeName = request.getParameter("route_name");
        String pickupPoint = request.getParameter("pickup_point");
        String busNumber = request.getParameter("bus_number");

        Transport newAllocation = new Transport(0, studentId, "", routeName, pickupPoint, busNumber);
        transportDao.allocateTransport(newAllocation);

        response.sendRedirect("transport");
    }
}