package servlet;

import dao.BloodInventoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/UpdateInventoryServlet")
public class UpdateInventoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BloodInventoryDAO dao = new BloodInventoryDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bloodGroup = request.getParameter("bloodGroup");
        String action = request.getParameter("action");

        if (bloodGroup == null || action == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
            return;
        }

        int change = 0;
        if ("increment".equals(action)) {
            change = 1;
        } else if ("decrement".equals(action)) {
            change = -1;
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
            return;
        }

        try {
            boolean ok = dao.updateUnits(bloodGroup, change);
            if (!ok) {
                // If update failed (e.g. blood group not found), you can handle it here
                // For now, redirect back and show inventory
            }
            response.sendRedirect("inventory.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error updating inventory");
        }
    }
}
