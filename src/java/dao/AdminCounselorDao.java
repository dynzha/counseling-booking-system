/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Counselor;
import util.DBConnection;
import java.sql.*;
import java.util.*;

public class AdminCounselorDao {

    public List<Counselor> getAllCounselors() {
        List<Counselor> list = new ArrayList<>();
        String sql = "SELECT * FROM COUNSELOR ORDER BY COUNSELOR_ID";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Counselor c = new Counselor();
                c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                c.setName(rs.getString("NAME"));
                c.setEmail(rs.getString("EMAIL"));
                c.setPassword(rs.getString("PASSWORD"));
                c.setSpecialization(rs.getString("SPECIALIZATION"));
                c.setExperience(rs.getInt("EXPERIENCE"));
                list.add(c);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Counselor getCounselorById(int id) {
        String sql = "SELECT * FROM COUNSELOR WHERE COUNSELOR_ID=?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Counselor c = new Counselor();
                c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                c.setName(rs.getString("NAME"));
                c.setEmail(rs.getString("EMAIL"));
                c.setPassword(rs.getString("PASSWORD"));
                c.setSpecialization(rs.getString("SPECIALIZATION"));
                c.setExperience(rs.getInt("EXPERIENCE"));
                return c;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Counselor c) {
        String sql = "INSERT INTO COUNSELOR (NAME, EMAIL, PASSWORD, SPECIALIZATION, EXPERIENCE) VALUES (?,?,?,?,?)";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getPassword());
            ps.setString(4, c.getSpecialization());
            ps.setInt(5, c.getExperience());

            return ps.executeUpdate() == 1;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(Counselor c) {

        String sql = "UPDATE COUNSELOR " +
                     "SET NAME=?, EMAIL=?, SPECIALIZATION=?, EXPERIENCE=? " +
                     "WHERE COUNSELOR_ID=?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getSpecialization());
            ps.setInt(4, c.getExperience());
            ps.setInt(5, c.getCounselorId());

            int rows = ps.executeUpdate();
            System.out.println("COUNSELOR UPDATE rows affected: " + rows);

            return rows == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM COUNSELOR WHERE COUNSELOR_ID=?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}
