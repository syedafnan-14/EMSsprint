package com.electricity.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnection {
    private static final String URL = "jdbc:derby:ElectricityDB;create=true";
    private static final String USER = "";
    private static final String PASSWORD = "";

    private static Connection connection;
  
    static {
        try {
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
            createTables();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        }
        return connection;
    }

    private static void createTables() {
        try (Statement stmt = connection.createStatement()) {

            // Customer Table
            stmt.executeUpdate("""
                CREATE TABLE Customer (
                    CustomerID VARCHAR(13) PRIMARY KEY,
                    Title VARCHAR(10),
                    CustomerName VARCHAR(50),
                    Email VARCHAR(100),
                    MobileNumber VARCHAR(15),
                    UserID VARCHAR(20),
                    Password VARCHAR(30)
                )
            """);

        } catch (SQLException e) {
            // Ignore "already exists" error
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Bill Table
            stmt.executeUpdate("""
                CREATE TABLE Bill (
                    BillID INT PRIMARY KEY,
                    CustomerID VARCHAR(13),
                    BillNumber INT,
                    Amount DECIMAL(10, 2),
                    IsPaid BOOLEAN,
                    BillDate DATE,
                    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
                )
            """);
            
            

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Payment Table
            stmt.executeUpdate("""
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    CustomerID VARCHAR(13) NOT NULL,
    BillID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    PaymentMethod VARCHAR(20) NOT NULL,
    PGCharge DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (BillID) REFERENCES Bill(BillID)
)

            """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Complaint Table
            stmt.executeUpdate("""
                CREATE TABLE Complaint (
                    ComplaintID VARCHAR(13) PRIMARY KEY,
                    CustomerID VARCHAR(13),
                    ComplaintType VARCHAR(50),
                    Category VARCHAR(50),
                    ContactPerson VARCHAR(50),
                    Landmark VARCHAR(100),
                    ConsumerNumber VARCHAR(13),
                    ProblemDescription CLOB,
                    MobileNumber VARCHAR(15),
                    Address CLOB,
                    ComplaintDate DATE,
                    Status VARCHAR(20),
                    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
                )
            """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Transaction Table
            stmt.executeUpdate("""
                CREATE TABLE PaymentTransaction (
                    TransactionID INT PRIMARY KEY,
                    PaymentID INT,
                    CardNumber VARCHAR(16),
                    CardHolderName VARCHAR(50),
                    ExpiryDate VARCHAR(5),
                    CVV VARCHAR(3),
                    TransactionDate DATE,
                    FOREIGN KEY (PaymentID) REFERENCES Payment(PaymentID)
                )
            """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }
        
        try (Statement stmt = connection.createStatement()) {

            // Transaction Table
            stmt.executeUpdate("""
                CREATE TABLE Admin (
    AdminID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL
)

              """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }
        
        try (Statement stmt = connection.createStatement()) {

            // SME Table
            stmt.executeUpdate("""
CREATE TABLE SME (
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    MobileNumber VARCHAR(15) NOT NULL,
    UserID VARCHAR(20) UNIQUE NOT NULL,
    Password CHAR(60) NOT NULL)
            """);

        } catch (SQLException e) {
            // Ignore "table already exists"
            if (!"X0Y32".equals(e.getSQLState())) e.printStackTrace();
        }


        
        
        
    }
    
    
}
