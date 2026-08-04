//package com.logger.hrms.dao;
//
//import com.logger.hrms.config.DBConnection;
//import com.logger.hrms.model.Document;
//
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.util.List;
//
//public class DocumentDao {
//
//    public void uploadDocument(Document document) throws Exception{
//        String sql = "INSERT INTO documents(employee_id, file_name, file_type,file_size, file_path, uploaded_at) VALUES(?,?,?,?,?,?)";
//        try(Connection con = DBConnection.getConnection();
//        PreparedStatement ps = con.prepareStatement(sql)){
//
//
//        }
//    }
//    public List<Document> getAllDocuments() throws Exception{
//
//        String sql = "SELECT * FROM documents";
//        try(Connection con = DBConnection.getConnection();
//            PreparedStatement ps = con.prepareStatement(sql)){
//
//
//        }
//    }
//
//}
