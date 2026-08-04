package com.logger.hrms.service;

import com.logger.hrms.dao.LoginDao;
import com.logger.hrms.model.Employee;


public class LoginService {

    LoginDao dao = new LoginDao();

    public Employee login(String email, String password) {
        return dao.login(email, password);
    }
}