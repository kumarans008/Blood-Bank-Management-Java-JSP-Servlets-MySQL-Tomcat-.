package dao;

import java.sql.*;
import models.ContactMessage;
import util.DBUtil;

public class ContactDAO {

    public boolean insertMessage(ContactMessage msg) {
        boolean success = false;
        String query = "INSERT INTO contact_messages (name, email, subject, message) VALUES (?, ?, ?, ?)";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, msg.getName());
            ps.setString(2, msg.getEmail());
            ps.setString(3, msg.getSubject());
            ps.setString(4, msg.getMessage());

            int rows = ps.executeUpdate();
            success = rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }
}
