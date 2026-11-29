/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Appointment;
import bean.Counselor;
import bean.Student;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AdminDashboardDao {

    public List<Appointment> getAllAppointments() {

        List<Appointment> list = new ArrayList<>();

        String sql = "SELECT * FROM APPOINTMENT";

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

    public List<Counselor> getAllCounselors() {

        List<Counselor> list = new ArrayList<>();

        String sql = "SELECT COUNSELOR_ID, NAME, EMAIL, PASSWORD, SPECIALIZATION, EXPERIENCE FROM COUNSELOR";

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

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Student> getAllStudents() {

        List<Student> list = new ArrayList<>();

        String sql = "SELECT STUDENT_ID, FULLNAME FROM STUDENT";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Student s = new Student();
                s.setStudentId(rs.getInt("STUDENT_ID"));
                s.setFullname(rs.getString("FULLNAME"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public List<Object[]> getAppointmentCountByType() {

        List<Object[]> list = new ArrayList<>();

        String sql = "SELECT COUNSELING_TYPE, COUNT(*) " +
                     "FROM APPOINTMENT GROUP BY COUNSELING_TYPE";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Object[] row = new Object[2];
                row[0] = rs.getString(1);
                row[1] = rs.getInt(2);
                list.add(row);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }


}