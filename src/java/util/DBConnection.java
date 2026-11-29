/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package util;

import java.sql.*;

public class DBConnection {

    public static Connection createConnection() {
        Connection con = null;

        // Defaults match a local Java DB (Derby) set up with sql/01_schema.sql.
        // Override with environment variables DB_URL, DB_USER, DB_PASSWORD.
        String url = env("DB_URL", "jdbc:derby://localhost:1527/counseling_db");
        String user = env("DB_USER", "app");
        String password = env("DB_PASSWORD", "app");

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");

            con = DriverManager.getConnection(url, user, password);
            System.out.println("Printing connection object: " + con);

        } catch (ClassNotFoundException e) {
            System.out.println("Driver class not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Database connection error!");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("Other error!");
            e.printStackTrace();
        }

        return con;
    }

    private static String env(String key, String fallback) {
        String value = System.getenv(key);
        return (value == null || value.isEmpty()) ? fallback : value;
    }
}

