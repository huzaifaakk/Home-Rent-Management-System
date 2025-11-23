package com.mycompany.sqlconnection;

import java.sql.Connection; // Import the Connection interface
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.swing.JOptionPane;


public class DatabaseConnection {
    
    private static final String DB_URL = "jdbc:sqlserver://DESKTOP-8BL3MIG;databaseName=HOUSE_RENTAL_MANAGEMENT;encrypt=true;trustServerCertificate=true";
    private static final String DB_USER = "dbms";
    private static final String DB_PASSWORD = "zain";
    
    private Connection conn;
    private PreparedStatement prepState;
    private ResultSet rs;

    public DatabaseConnection() {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            System.out.println("Connection Established");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("Connection not established");
            JOptionPane.showMessageDialog(null, "Failed to connect to the database. Error: " + e.getMessage());
        }
    }

    public ResultSet runSelect(String query) { // Selecting Statement
        try {
            prepState = conn.prepareStatement(query);
            rs = prepState.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
        return rs;
    }

    public void runDML(String query) { // Inserting Statement
        try {
            prepState = conn.prepareStatement(query);
            prepState.executeUpdate();
            System.out.println("Record updated successfully");
        } catch (SQLException e) {
        }
    }

    Object getConnection() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    ResultSet RunSelect(String query) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
