package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import util.DBUtil;
import models.Donor;

public class DonorDAO {
    public boolean insertDonor(Donor donor) {
        String sql = "INSERT INTO donors (name, blood_group, contact, email, city) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, donor.getName());
            stmt.setString(2, donor.getBloodGroup());
            stmt.setString(3, donor.getContact());
            stmt.setString(4, donor.getEmail());
            stmt.setString(5, donor.getCity());

            int rows = stmt.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();  // important to check in Eclipse console
            return false;
        }
    }
}
