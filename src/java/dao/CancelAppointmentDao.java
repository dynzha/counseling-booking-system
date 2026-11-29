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

public class CancelAppointmentDao {

    private void expirePastAppointments(int studentId) {

        String sql =
            "UPDATE APPOINTMENT " +
            "SET STATUS = 'Expired' " +
            "WHERE STUDENT_ID = ? " +
            "AND APPOINTMENT_DATE < CURRENT_DATE " +
            "AND STATUS NOT IN ('Cancelled', 'Completed', 'Expired')";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Appointment> getByStudent(int studentId) {

        expirePastAppointments(studentId);

        List<Appointment> list = new ArrayList<>();

        String sql =
            "SELECT APPOINTMENT_ID, COUNSELING_TYPE, APPOINTMENT_DATE, " +
            "APPOINTMENT_TIME, STATUS " +
            "FROM APPOINTMENT " +
            "WHERE STUDENT_ID = ? " +
            "ORDER BY APPOINTMENT_DATE DESC";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Appointment a = new Appointment();
                a.setAppointmentId(rs.getString("APPOINTMENT_ID"));
                a.setCounselingType(rs.getString("COUNSELING_TYPE"));
                a.setAppointmentDate(rs.getDate("APPOINTMENT_DATE"));
                a.setAppointmentTime(rs.getTime("APPOINTMENT_TIME"));
                a.setStatus(rs.getString("STATUS"));
                list.add(a);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean cancel(String appointmentId) {

        String sql =
            "UPDATE APPOINTMENT " +
            "SET STATUS = 'Cancelled' " +
            "WHERE APPOINTMENT_ID = ? " +
            "AND STATUS NOT IN ('Cancelled', 'Completed', 'Expired') " +
            "AND APPOINTMENT_DATE >= CURRENT_DATE";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, appointmentId);
            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
