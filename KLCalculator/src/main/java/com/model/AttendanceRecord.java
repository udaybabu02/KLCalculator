package com.model;

public class AttendanceRecord {
    private String subjectName;
    private double lecture;
    private double tutorial;
    private double practical;
    private double skilling;
    private double finalResult;

    public AttendanceRecord() {}

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String name) { this.subjectName = name; }

    public double getLecture() { return lecture; }
    public void setLecture(double l) { this.lecture = l; }

    public double getTutorial() { return tutorial; }
    public void setTutorial(double t) { this.tutorial = t; }

    public double getPractical() { return practical; }
    public void setPractical(double p) { this.practical = p; }

    public double getSkilling() { return skilling; }
    public void setSkilling(double s) { this.skilling = s; }

    public double getFinalResult() { return finalResult; }
    public void setFinalResult(double res) { this.finalResult = res; }
}