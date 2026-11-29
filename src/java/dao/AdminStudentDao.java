/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import bean.Student;
import util.DBConnection;
import java.sql.*;
import java.util.*;

public class AdminStudentDao {

    public boolean insert(Student s) throws Exception {
        String sql="INSERT INTO STUDENT(FULLNAME,EMAIL,STUDENT_NO,PHONE,PASSWORD) VALUES(?,?,?,?,?)";
        try(Connection c=DBConnection.createConnection();
            PreparedStatement p=c.prepareStatement(sql)){
            p.setString(1,s.getFullname());
            p.setString(2,s.getEmail());
            p.setString(3,s.getStudentNo());
            p.setString(4,s.getPhone());
            p.setString(5,s.getPassword());
            return p.executeUpdate()==1;
        }
    }

    public List<Student> getAllStudents(){
        List<Student> list=new ArrayList<>();
        String sql="SELECT * FROM STUDENT ORDER BY STUDENT_ID DESC";
        try(Connection c=DBConnection.createConnection();
            PreparedStatement p=c.prepareStatement(sql);
            ResultSet r=p.executeQuery()){
            while(r.next()){
                Student s=new Student();
                s.setStudentId(r.getInt("STUDENT_ID"));
                s.setFullname(r.getString("FULLNAME"));
                s.setEmail(r.getString("EMAIL"));
                s.setStudentNo(r.getString("STUDENT_NO"));
                s.setPhone(r.getString("PHONE"));
                s.setPassword(r.getString("PASSWORD"));
                list.add(s);
            }
        }catch(Exception e){e.printStackTrace();}
        return list;
    }

    public Student getStudentById(int id){
        String sql="SELECT * FROM STUDENT WHERE STUDENT_ID=?";
        try(Connection c=DBConnection.createConnection();
            PreparedStatement p=c.prepareStatement(sql)){
            p.setInt(1,id);
            ResultSet r=p.executeQuery();
            if(r.next()){
                Student s=new Student();
                s.setStudentId(id);
                s.setFullname(r.getString("FULLNAME"));
                s.setEmail(r.getString("EMAIL"));
                s.setStudentNo(r.getString("STUDENT_NO"));
                s.setPhone(r.getString("PHONE"));
                s.setPassword(r.getString("PASSWORD"));
                return s;
            }
        }catch(Exception e){e.printStackTrace();}
        return null;
    }

    public boolean update(Student s) throws Exception {

    String sql = "UPDATE STUDENT SET " +
             "FULLNAME=?, EMAIL=?, STUDENT_NO=?, PHONE=?, PASSWORD=? " +
             "WHERE STUDENT_ID=?";

try (Connection c = DBConnection.createConnection();
     PreparedStatement p = c.prepareStatement(sql)) {

    p.setString(1, s.getFullname());
    p.setString(2, s.getEmail());
    p.setString(3, s.getStudentNo());
    p.setString(4, s.getPhone());
    p.setString(5, s.getPassword());
    p.setInt(6, s.getStudentId());

    int rows = p.executeUpdate();
    System.out.println("STUDENT UPDATE rows affected: " + rows);

    return rows == 1;
}
}


    public boolean delete(int id) throws Exception {
        String sql="DELETE FROM STUDENT WHERE STUDENT_ID=?";
        try(Connection c=DBConnection.createConnection();
            PreparedStatement p=c.prepareStatement(sql)){
            p.setInt(1,id);
            return p.executeUpdate()==1;
        }
    }
}
