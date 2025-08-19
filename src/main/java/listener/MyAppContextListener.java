//package listener;
//
//import com.mysql.cj.jdbc.AbandonedConnectionCleanupThread;
//import jakarta.servlet.ServletContextEvent;
//import jakarta.servlet.ServletContextListener;
//import jakarta.servlet.annotation.WebListener;
//
//import java.sql.Driver;
//import java.sql.DriverManager;
//import java.sql.SQLException;
//import java.util.Enumeration;
//
//@WebListener
//public class MyAppContextListener implements ServletContextListener {
//
//    @Override
//    public void contextInitialized(ServletContextEvent sce) {
//        // Nothing needed here
//    }
//
//    @Override
//    public void contextDestroyed(ServletContextEvent sce) {
//        // Deregister JDBC drivers registered by this webapp to prevent memory leaks
//        Enumeration<Driver> drivers = DriverManager.getDrivers();
//        ClassLoader cl = Thread.currentThread().getContextClassLoader();
//
//        while (drivers.hasMoreElements()) {
//            Driver driver = drivers.nextElement();
//            // Only deregister drivers loaded by this webapp’s classloader
//            if (driver.getClass().getClassLoader() == cl) {
//                try {
//                    DriverManager.deregisterDriver(driver);
//                    System.out.println("Deregistered JDBC driver: " + driver);
//                } catch (SQLException e) {
//                    e.printStackTrace();
//                }
//            }
//        }
//
//        // Shutdown MySQL AbandonedConnectionCleanupThread to prevent thread leaks
//    AbandonedConnectionCleanupThread.checkedShutdown();
//   System.out.println("AbandonedConnectionCleanupThread shut down.");
//        }
//    }
