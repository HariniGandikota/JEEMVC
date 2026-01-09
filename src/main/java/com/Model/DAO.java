package com.Model;
import java.sql.*;
import java.util.*;

public class DAO {
    // 1. Database Connection Method
    public static Connection mycon() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Using standard port 3306 for 2026 MySQL installations
            String url = "jdbc:mysql://localhost:3306/ksrm"; 
            con = DriverManager.getConnection(url, "root", "root");
        } catch (Exception e) { 
            System.err.println("Connection Error: " + e.getMessage());
            e.printStackTrace(); 
        }
        return con;
    }

    // 2. Insert User (Registration)
    public static int insert(Data d) {
        int res = 0;
        String sql = "INSERT INTO jeemvc (userid, password, fullname, email, phoneno, gender) VALUES (?,?,?,?,?,?)";
        try (Connection con = mycon(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, d.getUserId());
            pst.setString(2, d.getPassword());
            pst.setString(3, d.getFullName());
            pst.setString(4, d.getEmail());
            pst.setLong(5, d.getPhoneno());
            pst.setString(6, d.getGender());
            res = pst.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return res;
    }

    // 3. Validate User (Login)
    public static boolean validate(Data d) {
        boolean status = false;
        String sql = "SELECT * FROM jeemvc WHERE userid=? AND password=?";
        try (Connection con = mycon(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, d.getUserId());
            pst.setString(2, d.getPassword());
            try (ResultSet rs = pst.executeQuery()) {
                status = rs.next();
            }
        } catch (Exception e) { e.printStackTrace(); }
        return status;
    }

    // 4. Fetch Method (Used by EditProfile.jsp with ListIterator)
    public static List<Data> fetch(Data d) {
        List<Data> li = new ArrayList<>();
        String sql = "SELECT * FROM jeemvc WHERE userid = ?";
        try (Connection con = mycon(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, d.getUserId());
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Data d2 = new Data();
                    d2.setUserId(rs.getInt("userid"));
                    d2.setPassword(rs.getString("password"));
                    d2.setFullName(rs.getString("fullname"));
                    d2.setEmail(rs.getString("email"));
                    d2.setPhoneno(rs.getLong("phoneno"));
                    d2.setGender(rs.getString("gender"));
                    li.add(d2);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return li;
    }

    // 5. Get Single User Details
    public static Data getUserDetails(int userId) {
        Data d = null;
        String sql = "SELECT * FROM jeemvc WHERE userid = ?";
        try (Connection con = mycon(); PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, userId);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    d = new Data();
                    d.setUserId(rs.getInt("userid"));
                    d.setPassword(rs.getString("password"));
                    d.setFullName(rs.getString("fullname"));
                    d.setEmail(rs.getString("email"));
                    d.setPhoneno(rs.getLong("phoneno"));
                    d.setGender(rs.getString("gender"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return d;
    }

    // 6. Delete User
    public static int delete(Data d) {
        int res = 0;
       try {
    	   Connection con=DAO.mycon();
    	   String sql1="delete from jeemvc where userid=?";
    	   PreparedStatement pst=con.prepareStatement(sql1);
    	   pst.setInt(1, d.getUserId());
    	   res=pst.executeUpdate();
        } catch (Exception e) {
        	e.printStackTrace(); 
        }
        return res;
    }

    // 7. Update User
    public static int update(Data d) {
        int res = 0;
        // Ensure column names (fullname, email, phoneno) match your SQL table exactly
        String sql = "UPDATE jeemvc SET password=?, fullname=?, email=?, phoneno=?, gender=? WHERE userid=?";
        
        try (Connection con = DAO.mycon();
             PreparedStatement pst = con.prepareStatement(sql)) {
            
            pst.setString(1, d.getPassword());
            pst.setString(2, d.getFullName());
            pst.setString(3, d.getEmail());
            pst.setLong(4, d.getPhoneno());
            pst.setString(5, d.getGender());
            pst.setInt(6, d.getUserId());
            
            res = pst.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

}
