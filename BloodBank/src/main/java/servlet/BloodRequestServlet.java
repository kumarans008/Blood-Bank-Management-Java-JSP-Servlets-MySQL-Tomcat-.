package servlet;

import dao.BloodRequestDAO;
import models.BloodRequest;
import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/BloodRequestServlet")
public class BloodRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String requesterName = request.getParameter("requesterName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String bloodGroup = request.getParameter("bloodGroup");
        int units = Integer.parseInt(request.getParameter("units"));
        String hospital = request.getParameter("hospital");
        String city = request.getParameter("city");
        String message = request.getParameter("message");

        BloodRequest bloodRequest = new BloodRequest(requesterName, email, phone, bloodGroup, units, hospital, city, message);
        BloodRequestDAO dao = new BloodRequestDAO();

        boolean success = dao.insertBloodRequest(bloodRequest);

        if (success) {
            request.setAttribute("message", "Your blood request has been submitted successfully!");
            RequestDispatcher rd = request.getRequestDispatcher("success.jsp");
            rd.forward(request, response);
        } else {
            request.setAttribute("error", "Failed to submit your request. Please try again.");
            RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
            rd.forward(request, response);
        }
    }
}
