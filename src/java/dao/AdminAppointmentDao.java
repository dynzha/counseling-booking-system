/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Appointment;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AdminAppointmentDao {

    private void expirePastAppointments() {
        String sql = "UPDATE APPOINTMENT " +
                     "SET STATUS='Expired' " +
                     "WHERE APPOINTMENT_DATE < CURRENT_DATE " +
                     "AND STATUS NOT IN ('Completed','Cancelled','Expired')";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Appointment> getAllAppointments() {
        expirePastAppointments();
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM APPOINTMENT ORDER BY APPOINTMENT_DATE DESC, APPOINTMENT_TIME DESC";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Appointment a = new Appointment();
                a.setAppointmentId(rs.getString("APPOINTMENT_ID"));
                a.setCounselingType(rs.getString("COUNSELING_TYPE"));
                a.setAppointmentDate(rs.getDate("APPOINTMENT_DATE"));
                a.setAppointmentTime(rs.getTime("APPOINTMENT_TIME"));
                a.setStudentId(rs.getInt("STUDENT_ID"));
                a.setCounselorId(rs.getInt("COUNSELOR_ID"));
                a.setStatus(rs.getString("STATUS"));
                list.add(a);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public Appointment getAppointmentById(String appointmentId) {
    String sql = "SELECT * FROM APPOINTMENT WHERE APPOINTMENT_ID=?";
    try (Connection con = DBConnection.createConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, appointmentId);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Appointment a = new Appointment();
                a.setAppointmentId(rs.getString("APPOINTMENT_ID"));
                a.setCounselingType(rs.getString("COUNSELING_TYPE"));
                a.setAppointmentDate(rs.getDate("APPOINTMENT_DATE"));
                a.setAppointmentTime(rs.getTime("APPOINTMENT_TIME"));
                a.setStudentId(rs.getInt("STUDENT_ID"));
                a.setCounselorId(rs.getInt("COUNSELOR_ID"));
                a.setStatus(rs.getString("STATUS"));
                return a;
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return null;
}

    public boolean updateStatus(String id, String status) {
        String sql = "UPDATE APPOINTMENT SET STATUS=? WHERE APPOINTMENT_ID=?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, id);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteAppointment(String id) {
        String sql = "DELETE FROM APPOINTMENT WHERE APPOINTMENT_ID=?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, id);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean addAppointment(String type, String dateStr, String timeStr, int studentId) {
        String sql = "INSERT INTO APPOINTMENT (APPOINTMENT_ID, COUNSELING_TYPE, APPOINTMENT_DATE, APPOINTMENT_TIME, STUDENT_ID, STATUS) " +
                     "VALUES (?, ?, ?, ?, ?, 'Pending')";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String appointmentId = generateAppointmentId();

            ps.setString(1, appointmentId);
            ps.setString(2, type);
            ps.setDate(3, java.sql.Date.valueOf(dateStr));
            ps.setTime(4, java.sql.Time.valueOf(timeStr + ":00"));
            ps.setInt(5, studentId);

            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    private String generateAppointmentId() {
        return "APPT_" + System.currentTimeMillis();
    }
}
