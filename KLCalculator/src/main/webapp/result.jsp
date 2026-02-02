<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.AttendanceRecord" %>
<!DOCTYPE html>
<html>
<head>
    <title>Calculation Result</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        
        .navbar-kl { 
            background-color: #9b1c1c; padding: 15px; padding-left: 100px;
            position: sticky; top: 0; z-index: 1000;
        } 
        .klu-logo-corner {
            position: fixed; left: 60px; top: 10px; width: 50px; height: 50px;
            z-index: 1100; background: white; padding: 6px; border-radius: 8px;
        }        
        .result-card { 
            background: white; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); 
            padding: 40px; margin-top: 50px; text-align: center;
        }
        .result-box {
            padding: 30px; border-radius: 12px; margin-top: 20px;
        }
       
        .bg-pass { background-color: #d1e7dd; color: #0f5132; border: 1px solid #badbcc; }
        .bg-fail { background-color: #f8d7da; color: #842029; border: 1px solid #f5c2c7; }
        
        .score-big { font-size: 3.5rem; font-weight: 700; }
        .btn-back { background-color: #448aff; color: white; border: none; padding: 10px 30px; border-radius: 8px; }
        .btn-back:hover { background-color: #3367d6; color: white; }
    </style>
</head>
<body>

<div class="klu-logo-corner">
    <img src="https://tse4.mm.bing.net/th/id/OIP.nqZNjUAlcOVmRBtqUNn4DwHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3" style="width: 100%;">
</div>

<nav class="navbar navbar-expand-lg navbar-kl">
    <div class="container-fluid text-white"><div class="fw-bold fs-5">KL University</div></div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="result-card">
                <h2 class="fw-bold mb-4" style="color: #2c3e50;">Attendance Result</h2>
                
                <% 
                    AttendanceRecord rec = (AttendanceRecord) request.getAttribute("record");
                    if (rec != null) {
                        
                        String cssClass = (rec.getFinalResult() >= 85) ? "bg-pass" : "bg-fail";
                        String icon = (rec.getFinalResult() >= 85) ? "fa-check-circle" : "fa-exclamation-triangle";
                %>
                
                <div class="result-box <%= cssClass %>">
                    <h4 class="text-uppercase mb-3"><%= rec.getSubjectName() %></h4>
                    
                    <i class="fas <%= icon %> fa-3x mb-3"></i>
                    
                    <div class="score-big">
                        <%= String.format("%.2f", rec.getFinalResult()) %>%
                    </div>
                    
                    <p class="mt-2 fw-bold">
                        <%= (rec.getFinalResult() >= 85) ? "Safe Zone" : "Attendance Shortage!" %>
                    </p>
                    
                    <hr>
                    <div class="row text-muted small fw-bold">
                        <div class="col-3 border-end">Lecture (100%)<br><span class="text-dark"><%= rec.getLecture() %>%</span></div>
                        <div class="col-3 border-end">Tutorial (25%)<br><span class="text-dark"><%= rec.getTutorial() %>%</span></div>
                        <div class="col-3 border-end">Practical (50%)<br><span class="text-dark"><%= rec.getPractical() %>%</span></div>
                        <div class="col-3">Skilling (25%)<br><span class="text-dark"><%= rec.getSkilling() %>%</span></div>
                    </div>
                </div>

                <div class="mt-4">
                    <a href="index.jsp" class="btn btn-back text-decoration-none">
                        <i class="fas fa-calculator me-2"></i>Calculate Another
                    </a>
                </div>

                <% } else { %>
                    <h3 class="text-danger">No Data Found</h3>
                    <a href="index.jsp" class="btn btn-back">Go Back</a>
                <% } %>
            </div>
        </div>
    </div>
</div>

</body>
</html>