package com.dao;
import com.model.AttendanceRecord;

public interface AttendanceDAO {
    boolean calculateAndSave(AttendanceRecord record);
}