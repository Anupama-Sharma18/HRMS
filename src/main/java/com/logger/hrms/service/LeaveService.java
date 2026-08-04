package com.logger.hrms.service;

import com.logger.hrms.dao.LeaveDao;
import com.logger.hrms.model.Leave;
import com.logger.hrms.model.LeaveStatus;

import java.sql.Timestamp;
import java.util.List;

public class LeaveService {

LeaveDao leaveDao = new LeaveDao();
//LeaveStatus leaveStatus
public void applyLeave(Leave leave) throws Exception{

    if(leave.getStartDate().isAfter(leave.getEndDate())){
        System.out.println("Start date cannot be after end date.");
    }
//    default status
    leave.setStatus(LeaveStatus.PENDING);
//    Applied date
    leave.setAppliedDate(new Timestamp(System.currentTimeMillis()));
//    save in DB
    leaveDao.addLeave(leave);

}

//for admin (approve leave)
    public void approveLeave(int leaveId) throws Exception{
    leaveDao.updateStatus(leaveId, LeaveStatus.APPROVED);

    }

//    for admin(reject leave)
    public void rejectLeave(int leaveId) throws Exception{
        leaveDao.updateStatus(leaveId, LeaveStatus.REJECTED);
    }

    public List<Leave> getAllLeaves() throws Exception{
    return leaveDao.getAllLeaves();
    }


}
