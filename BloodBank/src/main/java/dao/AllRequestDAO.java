package dao;

import java.sql.*;
import java.util.*;
import models.Donor;
import models.BloodRequest;
import util.DBUtil;

public class AllRequestDAO {

    // ✅ Fetch all donor requests
    public List<Donor> getAllDonors() {
        List<Donor> donors = new ArrayList<>();
        String sql = "SELECT id, name, blood_group, contact, email, city FROM donors";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Donor donor = new Donor();
                donor.setId(rs.getInt("id"));
                donor.setName(rs.getString("name"));
                donor.setBloodGroup(rs.getString("blood_group"));
                donor.setContact(rs.getString("contact"));
                donor.setEmail(rs.getString("email"));
                donor.setCity(rs.getString("city"));
                donors.add(donor);
            }

        } catch (SQLException e) {
            System.out.println("❌ Error fetching donors:");
            e.printStackTrace();
        }

        return donors;
    }

    // ✅ Fetch all blood requests
    public List<BloodRequest> getAllBloodRequests() {
        List<BloodRequest> bloodRequests = new ArrayList<>();
        String sql = "SELECT id, requester_name, email, phone, blood_group, units, hospital, city, message FROM blood_requests";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                BloodRequest req = new BloodRequest();
                req.setId(rs.getInt("id"));
                req.setRequesterName(rs.getString("requester_name"));
                req.setEmail(rs.getString("email"));
                req.setPhone(rs.getString("phone"));
                req.setBloodGroup(rs.getString("blood_group"));
                req.setUnits(rs.getInt("units"));
                req.setHospital(rs.getString("hospital"));
                req.setCity(rs.getString("city"));
                req.setMessage(rs.getString("message"));
                bloodRequests.add(req);
            }

        } catch (SQLException e) {
            System.out.println("❌ Error fetching blood requests:");
            e.printStackTrace();
        }

        return bloodRequests;
    }
}
