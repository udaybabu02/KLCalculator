<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.AttendanceRecord" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>KLU Attendance Calculator</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { 
        background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; padding-bottom: 350px; /* Space for large footer */ }
        
       
        .navbar-kl { background-color: #9b1c1c; padding: 15px 15px 15px 100px; position: sticky; top: 0; z-index: 1000; box-shadow: 0 2px 10px rgba(0,0,0,0.1); } 
        .klu-logo-corner { position: fixed; left: 60px; width: 50px; height: 50px; z-index: 1100; background: white; padding: 6px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }        
        
        
        .calculator-card { background: white; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); padding: 40px; margin-top: 50px; }
        .input-box { border: 1px solid #eef2f7; border-radius: 12px; padding: 20px; position: relative; margin-bottom: 20px; text-align: left; }
        .badge-kl { position: absolute; top: 15px; right: 20px; background-color: #448aff; color: white; border-radius: 20px; padding: 2px 10px; font-size: 0.75rem; }
        .btn-calculate { background-color: #448aff; border: none; padding: 12px 30px; border-radius: 8px; font-weight: 600; color: white; transition: 0.3s; }
        .btn-calculate:hover { background-color: #3367d6; transform: translateY(-1px); }
        .btn-history { background-color: #7c4dff; color: white; border: none; border-radius: 8px; padding: 8px 15px; margin-bottom: 20px; font-weight: 500; }
        .nav-text-small { font-size: 0.90rem; font-weight: 600; letter-spacing: 0.5px; cursor: pointer; }

        
        .result-footer {
            position: fixed; bottom: 0; left: 0; width: 100%;
            background-color: white; 
            border-top: 1px solid #ddd;
            z-index: 2000;
            padding: 20px 0;
            box-shadow: 0 -10px 30px rgba(0,0,0,0.1);
            animation: slideUp 0.5s ease-out;
            display: flex; justify-content: center;
        }

       
        .result-card-inner {
            width: 80%; max-width: 900px;
            border-radius: 12px;
            padding: 20px 40px;
            text-align: center;
            position: relative;
        }

        
        .card-fail { background-color: #f8d7da; color: #842029; border: 1px solid #f5c2c7; }
        .card-pass { background-color: #d1e7dd; color: #0f5132; border: 1px solid #badbcc; }

        .subject-title { font-size: 1.2rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; margin-bottom: 10px; }
        .main-score { font-size: 3.5rem; font-weight: 800; line-height: 1.2; }
        .status-text { font-size: 1.1rem; font-weight: 700; margin-bottom: 15px; }
        
        .divider { border-top: 1px solid rgba(0,0,0,0.1); margin: 15px 0; }
        
        .detail-item { font-size: 0.9rem; font-weight: 600; }
        .detail-val { display: block; font-size: 1.1rem; font-weight: 800; }

        .btn-another {
            background-color: #448aff; color: white; border: none;
            padding: 10px 25px; border-radius: 8px; font-weight: 600;
            margin-top: 15px; text-decoration: none; display: inline-block;
        }
        .btn-another:hover { background-color: #2962ff; color: white; }

        @keyframes slideUp { from { transform: translateY(100%); } to { transform: translateY(0); } }
    </style>
</head>
<body>

<div class="klu-logo-corner">
    <img src="https://tse4.mm.bing.net/th/id/OIP.nqZNjUAlcOVmRBtqUNn4DwHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3" alt="KL Logo" style="width: 100%; height: 100%; object-fit: contain;">
</div>

<nav class="navbar navbar-expand-lg navbar-kl">
    <div class="container-fluid text-white d-flex justify-content-between align-items-center">
        <div class="fw-bold fs-5">KL University</div>
        <div class="d-none d-lg-flex gap-4">
            <span class="nav-text-small text-uppercase">Home</span>
            <span class="nav-text-small text-uppercase">Attendance by L-T-P-S</span>
            <span class="nav-text-small text-uppercase">Subject Attendance</span>
        </div>
        <div class="d-flex gap-3 align-items-center fs-5"></div>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="calculator-card text-center">
                <h2 class="fw-bold mb-1" style="color: #2c3e50;">L-T-P-S Calculator Pro</h2>
                <p class="text-muted mb-4">Advanced Academic Performance Analytics</p>

                <% if("limit_exceeded".equals(request.getParameter("error"))) { %>
                    <div class="alert alert-danger mb-3">
                        <i class="fas fa-exclamation-triangle"></i> Error: Values cannot exceed 100%.
                    </div>
                <% } %>
                
                <div class="text-start">
                    <button class="btn btn-history"><i class="fas fa-history me-2"></i>Show History</button>
                </div>

                <form action="calculate" method="POST">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="input-box">
                                <label class="small fw-bold text-secondary">Subject Name (Optional)</label>
                                <input type="text" name="subjectName" class="form-control mt-2 border-0 bg-light" placeholder="Enter subject name">
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-box">
                                <span class="badge-kl">100%</span>
                                <label class="small fw-bold text-secondary">Lecture Component (%)</label>
                                <input type="number" step="0.01" max="100" name="lecture" class="form-control mt-2 border-0 bg-light" placeholder="Enter percentage" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-box">
                                <span class="badge-kl">25%</span>
                                <label class="small fw-bold text-secondary">Tutorial Component (%)</label>
                                <input type="number" step="0.01" max="100" name="tutorial" class="form-control mt-2 border-0 bg-light" placeholder="Enter percentage" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-box">
                                <span class="badge-kl">50%</span>
                                <label class="small fw-bold text-secondary">Practical Component (%)</label>
                                <input type="number" step="0.01" max="100" name="practical" class="form-control mt-2 border-0 bg-light" placeholder="Enter percentage" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="input-box">
                                <span class="badge-kl">25%</span>
                                <label class="small fw-bold text-secondary">Skilling Component (%)</label>
                                <input type="number" step="0.01" max="100" name="skilling" class="form-control mt-2 border-0 bg-light" placeholder="Enter percentage" required>
                            </div>
                        </div>
                    </div>
                    
                    <div class="d-flex justify-content-center gap-3 mt-4">
                        <button type="submit" class="btn btn-calculate shadow-sm">Calculate Attendance</button>
                        <button type="reset" class="btn btn-outline-secondary px-4 border-0">Reset</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<% 
    AttendanceRecord rec = (AttendanceRecord) request.getAttribute("record");
    if (rec != null) {
        boolean pass = rec.getFinalResult() >= 85;
        String cardClass = pass ? "card-pass" : "card-fail";
        String icon = pass ? "fa-check-circle" : "fa-exclamation-triangle";
        String statusText = pass ? "Good Standing!" : "Attendance Shortage!";
%>
    <div class="result-footer">
        <div class="result-card-inner <%= cardClass %>">
            
            <div class="subject-title">
                <%= rec.getSubjectName().toUpperCase() %>
            </div>

            <div class="mb-2">
                <i class="fas <%= icon %> fa-3x"></i>
            </div>

            <div class="main-score">
                <%= String.format("%.2f", rec.getFinalResult()) %>%
            </div>

            <div class="status-text">
                <%= statusText %>
            </div>

            <div class="divider"></div>

            <div class="row">
                <div class="col detail-item">Lecture (100%)<span class="detail-val"><%= rec.getLecture() %>%</span></div>
                <div class="col detail-item">Tutorial (25%)<span class="detail-val"><%= rec.getTutorial() %>%</span></div>
                <div class="col detail-item">Practical (50%)<span class="detail-val"><%= rec.getPractical() %>%</span></div>
                <div class="col detail-item">Skilling (25%)<span class="detail-val"><%= rec.getSkilling() %>%</span></div>
            </div>

            <div>
                <a href="index.jsp" class="btn-another">
                    <i class="fas fa-calculator me-2"></i>Calculate Another
                </a>
            </div>

        </div>
    </div>
<% } %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>