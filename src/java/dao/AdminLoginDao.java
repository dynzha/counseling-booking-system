/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Admin;
import util.DBConnection;
import java.sql.*;

public class AdminLoginDao {

    public Admin loginAdmin(String email, String password) {

        Admin admin = null;
        String sql = "SELECT ADMIN_ID, EMAIL FROM ADMIN WHERE EMAIL=? AND PASSWORD=?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = new Admin();
                admin.setAdminId(rs.getInt("ADMIN_ID"));
                admin.setUsername(rs.getString("EMAIL")); 
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return admin;
    }
}
