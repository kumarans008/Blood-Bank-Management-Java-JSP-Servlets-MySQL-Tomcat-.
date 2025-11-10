package servlet;

import dao.AllRequestDAO;
import models.Donor;
import models.BloodRequest;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/AllRequestServlet")
public class AllRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AllRequestDAO dao = new AllRequestDAO();

        // Fetch data from DB
        List<Donor> donorList = dao.getAllDonors();
        List<BloodRequest> bloodList = dao.getAllBloodRequests();

        // Pass lists to JSP
        request.setAttribute("donorList", donorList);
        request.setAttribute("bloodList", bloodList);

        RequestDispatcher rd = request.getRequestDispatcher("all_requests.jsp");
        rd.forward(request, response);
    }
}
