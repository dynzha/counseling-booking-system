/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Counselor;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentCounselorDao {

    public List<Counselor> getBySpecialization(String specialization) {
        List<Counselor> list = new ArrayList<>();
        String sql = "SELECT * FROM COUNSELOR WHERE SPECIALIZATION = ? ORDER BY EXPERIENCE DESC";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, specialization);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Counselor c = new Counselor();
                    c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                    c.setName(rs.getString("NAME"));
                    c.setEmail(rs.getString("EMAIL"));
                    c.setSpecialization(rs.getString("SPECIALIZATION"));
                    c.setExperience(rs.getInt("EXPERIENCE"));
                    list.add(c);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Counselor> getAll() {
        List<Counselor> list = new ArrayList<>();
        String sql = "SELECT * FROM COUNSELOR ORDER BY SPECIALIZATION, EXPERIENCE DESC";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Counselor c = new Counselor();
                c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                c.setName(rs.getString("NAME"));
                c.setEmail(rs.getString("EMAIL"));
                c.setSpecialization(rs.getString("SPECIALIZATION"));
                c.setExperience(rs.getInt("EXPERIENCE"));
                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Counselor getById(int id) {
        String sql = "SELECT * FROM COUNSELOR WHERE COUNSELOR_ID = ?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Counselor c = new Counselor();
                    c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                    c.setName(rs.getString("NAME"));
                    c.setEmail(rs.getString("EMAIL"));
                    c.setSpecialization(rs.getString("SPECIALIZATION"));
                    c.setExperience(rs.getInt("EXPERIENCE"));
                    return c;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Counselor> getAvailableCounselors(String specialization, Date date, Time time) {
        List<Counselor> list = new ArrayList<>();
        String sql = "SELECT c.* FROM COUNSELOR c " +
                     "WHERE c.SPECIALIZATION = ? " +
                     "AND c.COUNSELOR_ID NOT IN (" +
                     "    SELECT COUNSELOR_ID FROM APPOINTMENT " +
                     "    WHERE APPOINTMENT_DATE = ? AND APPOINTMENT_TIME = ? AND STATUS='Pending'" +
                     ") " +
                     "ORDER BY c.EXPERIENCE DESC";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, specialization);
            ps.setDate(2, date);
            ps.setTime(3, time);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Counselor c = new Counselor();
                    c.setCounselorId(rs.getInt("COUNSELOR_ID"));
                    c.setName(rs.getString("NAME"));
                    c.setEmail(rs.getString("EMAIL"));
                    c.setSpecialization(rs.getString("SPECIALIZATION"));
                    c.setExperience(rs.getInt("EXPERIENCE"));
                    list.add(c);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
