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

public class CounselorDashboardDao {

    public void expirePastAppointments(int counselorId) {
        String sql =
            "UPDATE APPOINTMENT SET STATUS='Expired' " +
            "WHERE COUNSELOR_ID=? " +
            "AND APPOINTMENT_DATE < CURRENT_DATE " +
            "AND STATUS NOT IN ('Cancelled','Completed','Expired')";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, counselorId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Appointment> getAppointmentsByCounselor(int counselorId) {
        List<Appointment> list = new ArrayList<>();
        String sql =
            "SELECT * FROM APPOINTMENT " +
            "WHERE COUNSELOR_ID=? " +
            "ORDER BY APPOINTMENT_DATE DESC, APPOINTMENT_TIME ASC";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, counselorId);
            ResultSet rs = ps.executeQuery();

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

    public String getStatus(String appointmentId) {
        String sql = "SELECT STATUS FROM APPOINTMENT WHERE APPOINTMENT_ID=?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, appointmentId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getString("STATUS");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateDateTime(String id, Date d, Time t) {
        String sql =
            "UPDATE APPOINTMENT SET APPOINTMENT_DATE=?, APPOINTMENT_TIME=? " +
            "WHERE APPOINTMENT_ID=?";
        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setDate(1, d);
            ps.setTime(2, t);
            ps.setString(3, id);
            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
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
}
