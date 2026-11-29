/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Appointment;
import util.DBConnection;
import java.sql.*;

public class BookAppointmentDao {

    public String generateId() {
        String sql = "SELECT APPOINTMENT_ID FROM APPOINTMENT ORDER BY APPOINTMENT_ID DESC FETCH FIRST 1 ROWS ONLY";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            int next = 1;
            if (rs.next()) {
                next = Integer.parseInt(rs.getString(1).substring(3)) + 1;
            }
            return "APP" + String.format("%03d", next);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(Appointment a) {
        String sql = "INSERT INTO APPOINTMENT " +
                     "(APPOINTMENT_ID, COUNSELING_TYPE, APPOINTMENT_DATE, APPOINTMENT_TIME, STUDENT_ID, COUNSELOR_ID, STATUS) " +
                     "VALUES (?,?,?,?,?,?,?)";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, a.getAppointmentId());
            ps.setString(2, a.getCounselingType());
            ps.setDate(3, a.getAppointmentDate());
            ps.setTime(4, a.getAppointmentTime());
            ps.setInt(5, a.getStudentId());
            ps.setInt(6, a.getCounselorId());
            ps.setString(7, a.getStatus());

            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
