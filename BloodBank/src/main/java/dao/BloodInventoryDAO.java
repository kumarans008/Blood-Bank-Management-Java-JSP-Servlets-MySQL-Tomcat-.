package dao;

import java.sql.*;
import java.util.*;
import models.Inventory;
import util.DBUtil;

public class BloodInventoryDAO {

    public List<Inventory> getAllInventory() {
        List<Inventory> list = new ArrayList<>();
        String sql = "SELECT * FROM blood_inventory ORDER BY blood_group";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Inventory b = new Inventory();
                b.setId(rs.getInt("id"));
                b.setBloodGroup(rs.getString("blood_group"));
                b.setUnits(rs.getInt("units"));
                list.add(b);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean updateUnits(String bloodGroup, int change) {
        String sql = "UPDATE blood_inventory SET units = units + ? WHERE blood_group = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, change);
            stmt.setString(2, bloodGroup);
            int rows = stmt.executeUpdate();

            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
