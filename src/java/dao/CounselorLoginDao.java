/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Counselor;
import util.DBConnection;
import java.sql.*;

public class CounselorLoginDao {

    public Counselor loginCounselor(String email, String password) {
        Counselor counselor = null;

        String sql = "SELECT COUNSELOR_ID, NAME, EMAIL, SPECIALIZATION, EXPERIENCE "
                   + "FROM COUNSELOR WHERE EMAIL=? AND PASSWORD=?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                counselor = new Counselor();
                counselor.setCounselorId(rs.getInt("COUNSELOR_ID"));
                counselor.setName(rs.getString("NAME"));
                counselor.setEmail(rs.getString("EMAIL"));
                counselor.setSpecialization(rs.getString("SPECIALIZATION"));
                counselor.setExperience(rs.getInt("EXPERIENCE"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return counselor;
    }
}
