package servlet;

import dao.ContactDAO;
import models.ContactMessage;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        ContactMessage msg = new ContactMessage(name, email, subject, message);
        ContactDAO dao = new ContactDAO();

        boolean success = dao.insertMessage(msg);

        if (success) {
            request.setAttribute("message", "Your message has been sent successfully!");
            RequestDispatcher rd = request.getRequestDispatcher("success.jsp");
            rd.forward(request, response);
        } else {
            request.setAttribute("error", "Failed to send message. Please try again.");
            RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
            rd.forward(request, response);
        }
    }
}
