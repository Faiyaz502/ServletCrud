/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DaoUser;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DBServletConnection {

  private static final String URL = "jdbc:mysql://localhost:3306/mydb"; // your DB URL
    private static final String USER = "root";                            // your DB username
    private static final String PASSWORD = "root";                        // your DB password

    private static Connection connection  ;

//    // Private constructor to prevent instantiation
    private DBServletConnection() {
    }

//    public static Connection getConnection() {
//        if (connection == null){
//            try {
//                Class.forName("com.mysql.cj.jdbc.Driver");
//                connection = DriverManager.getConnection(URL, USER, PASSWORD);
//                System.out.println("✅ Connected to the database.");
//            } catch (ClassNotFoundException e) {
//                System.err.println("⚠️ Mysql JDBC Driver not found.");
////                e.printStackTrace();
//            } catch (SQLException ex) {
//                Logger.getLogger(DBServletConnection.class.getName()).log(Level.SEVERE, null, ex);
//            }
//        }
//        return connection;
//    }
    
 public static Connection getConnection() throws SQLException {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
        }
        return connection;
    }

}
