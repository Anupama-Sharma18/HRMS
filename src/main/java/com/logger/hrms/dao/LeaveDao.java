package com.logger.hrms.dao;

import com.logger.hrms.config.DBConnection;
import com.logger.hrms.model.Leave;
import com.logger.hrms.model.LeaveStatus;
import com.logger.hrms.model.LeaveType;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class LeaveDao {

    public void addLeave(Leave leave) throws Exception{
        String sql = "insert into leave_requests(employee_id, leave_type, start_date, end_date, reason, status, applied_date, action_date) values(?,?,?,?,?,?,?,?)";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, leave.getEmployeeId());
            ps.setString(2, leave.getType().name());
            ps.setDate(3, Date.valueOf(leave.getStartDate()));
            ps.setDate(4, Date.valueOf(leave.getEndDate()));
            ps.setString(5, leave.getReason());
            ps.setString(6, leave.getStatus().name());
            ps.setTimestamp(7, leave.getAppliedDate());
            ps.setTimestamp(8, leave.getActionDate());

            ps.executeUpdate();

        }
    }

    public void updateStatus(int leaveId, LeaveStatus status) throws Exception{
        String sql = "update leave_requests SET status=?, action_date=now() where leave_id=? ";
        try(Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)){
            ps.setString(1, status.name());
            ps.setInt(2, leaveId);
            ps.executeUpdate();
        }
    }

    public List<Leave> getAllLeaves() throws Exception{

        List<Leave> leaves = new ArrayList<>();
        String sql = "SELECT * FROM leave_requests";
        try(Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();){
            while(rs.next()){
                leaves.add(map(rs));
            }
            return leaves;
        }
    }

    public Leave getAllLeavesById(int leaveId) throws Exception{
        String sql = "SELECT * FROM leave_requests WHERE leave_id=?";
        try(Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
            ){
            ps.setInt(1, leaveId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                return map(rs);
            }
        }
        return null;

    }
    private Leave map(ResultSet rs) throws Exception{
        return new Leave(
                rs.getInt("leave_id"),
                rs.getInt("employee_id"),
                rs.getDate("start_date").toLocalDate(),
                rs.getDate("end_date").toLocalDate(),
                LeaveType.valueOf(rs.getString("leave_type")),
                LeaveStatus.valueOf(rs.getString("status")),
                rs.getString("reason"),
                rs.getTimestamp("applied_date"),
                rs.getTimestamp("action_date")
        );
    }

}
