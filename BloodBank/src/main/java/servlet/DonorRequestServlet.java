package servlet;

import dao.DonorDAO;
import models.Donor;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DonorRequestServlet")
public class DonorRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String bloodGroup = request.getParameter("bloodGroup");
        String contact = request.getParameter("phone");
        String email = request.getParameter("email");
        String city = request.getParameter("city");

        System.out.println("=== Donor Form Data Received ===");
        System.out.println("Name: " + name);
        System.out.println("BloodGroup: " + bloodGroup);
        System.out.println("Phone: " + contact);
        System.out.println("Email: " + email);
        System.out.println("City: " + city);

        Donor donor = new Donor(name, bloodGroup, contact, email, city);
        DonorDAO donorDAO = new DonorDAO();

        boolean success = donorDAO.insertDonor(donor);
        System.out.println("Insert Result: " + success);

        if (success) {
            request.setAttribute("message", "Thank you! Your donor request has been submitted successfully.");
            request.getRequestDispatcher("success.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Error submitting donor request. Please try again.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
