/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Student;
import util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class StudentLoginDao {

    public Student loginStudent(String email, String password) {

        Student student = null;
        String sql = "SELECT * FROM STUDENT WHERE EMAIL=? AND PASSWORD=?";

        try (Connection con = DBConnection.createConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                student = new Student();
                student.setStudentId(rs.getInt("STUDENT_ID"));
                student.setFullname(rs.getString("FULLNAME"));
                student.setEmail(rs.getString("EMAIL"));
                student.setStudentNo(rs.getString("STUDENT_NO"));
                student.setPhone(rs.getString("PHONE"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return student;
    }
}

