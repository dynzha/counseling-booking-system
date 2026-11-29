/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Student;
import util.DBConnection;
import java.sql.*;

public class StudentProfileDao {

    public Student getById(int studentId) {

        String sql = "SELECT * FROM STUDENT WHERE STUDENT_ID = ?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Student s = new Student();
                s.setStudentId(rs.getInt("STUDENT_ID"));
                s.setFullname(rs.getString("FULLNAME"));
                s.setStudentNo(rs.getString("STUDENT_NO"));
                s.setEmail(rs.getString("EMAIL"));
                s.setPhone(rs.getString("PHONE"));
                s.setPassword(rs.getString("PASSWORD"));
                return s;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean update(Student s) {

        String sql =
          "UPDATE STUDENT SET FULLNAME=?, EMAIL=?, PHONE=?, PASSWORD=? WHERE STUDENT_ID=?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, s.getFullname());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getPhone());
            ps.setString(4, s.getPassword());
            ps.setInt(5, s.getStudentId());

            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
