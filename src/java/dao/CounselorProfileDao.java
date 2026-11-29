/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Counselor;
import util.DBConnection;
import java.sql.*;

public class CounselorProfileDao {

    public Counselor getById(int id) {
        String sql = "SELECT * FROM COUNSELOR WHERE COUNSELOR_ID = ?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Counselor c = new Counselor();
                c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                c.setName(rs.getString("NAME"));
                c.setSpecialization(rs.getString("SPECIALIZATION"));
                c.setExperience(rs.getInt("EXPERIENCE"));
                c.setEmail(rs.getString("EMAIL"));
                c.setPassword(rs.getString("PASSWORD"));
                return c;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean update(Counselor c) {
        String sql = "UPDATE COUNSELOR SET NAME=?, SPECIALIZATION=?, EXPERIENCE=?, EMAIL=? WHERE COUNSELOR_ID=?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getName());
            ps.setString(2, c.getSpecialization());
            ps.setInt(3, c.getExperience());
            ps.setString(4, c.getEmail());
            ps.setInt(5, c.getCounselorId());

            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}

