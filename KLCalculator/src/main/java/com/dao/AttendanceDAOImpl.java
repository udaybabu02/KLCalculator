package com.dao;

import com.model.AttendanceRecord;
import com.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class AttendanceDAOImpl {
    
    public boolean calculateAndSave(AttendanceRecord record) {
        
        double weightedSum = (record.getLecture() * 1.0) + 
                             (record.getTutorial() * 0.25) + 
                             (record.getPractical() * 0.50) + 
                             (record.getSkilling() * 0.25);
                             
        double finalScore = weightedSum / 2.0; 
        
        record.setFinalResult(finalScore);

        
        String sql = "INSERT INTO attendance_records (subject_name, lecture_pct, tutorial_pct, practical_pct, skilling_pct, final_attendance) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
             
            if(conn == null) return false;

            ps.setString(1, record.getSubjectName());
            ps.setDouble(2, record.getLecture());
            ps.setDouble(3, record.getTutorial());
            ps.setDouble(4, record.getPractical());
            ps.setDouble(5, record.getSkilling());
            ps.setDouble(6, record.getFinalResult());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}