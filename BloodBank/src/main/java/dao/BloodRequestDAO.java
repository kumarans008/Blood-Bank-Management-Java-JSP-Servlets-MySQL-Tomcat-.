package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;


import util.DBUtil;
import models.BloodRequest;
public class BloodRequestDAO {

    public boolean insertBloodRequest(BloodRequest req) {
        String sql = "INSERT INTO blood_requests (requester_name, email, phone, blood_group, units, hospital, city, message) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, req.getRequesterName());
            stmt.setString(2, req.getEmail());
            stmt.setString(3, req.getPhone());
            stmt.setString(4, req.getBloodGroup());
            stmt.setInt(5, req.getUnits());
            stmt.setString(6, req.getHospital());
            stmt.setString(7, req.getCity());
            stmt.setString(8, req.getMessage());

            int rows = stmt.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

  
}
