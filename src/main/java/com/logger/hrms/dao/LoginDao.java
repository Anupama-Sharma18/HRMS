package com.logger.hrms.dao;

import com.logger.hrms.config.DBConnection;
import com.logger.hrms.model.Employee;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDao {

    public Employee login(String email, String password) {

        Employee employee = null;

        String sql = "SELECT * FROM employees WHERE email=? AND password=? AND status='ACTIVE'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {

                System.out.println("Employee Found");

                employee = new Employee();

                employee.setEmployeeId(rs.getInt("employee_id"));
                employee.setEmployeeCode(rs.getString("employee_code"));
                employee.setFullName(rs.getString("full_name"));
                employee.setEmail(rs.getString("email"));
                employee.setRole(rs.getString("role"));
                employee.setStatus(rs.getString("status"));

            }
//            else part service me likho
//            else {
//                System.out.println("Employee Not Found");
//            }


        } catch (Exception e) {
//            e.printStackTrace();
            throw new RuntimeException("Login Failed", e);
        }

        return employee;
    }
}