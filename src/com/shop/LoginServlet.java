package com.shop;

import java.io.*;
import java.util.*;
import java.text.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // ================= SESSION START =================
        HttpSession session = request.getSession();


        // ================= COOKIE FOR LOGIN COUNT =================
        int visitCount = 0;

        // Get all cookies from browser
        Cookie[] cookies = request.getCookies();

        if (cookies != null) {
            for (Cookie c : cookies) {
                // Check if loginCount cookie exists
                if (c.getName().equals("loginCount")) {

                    // Convert cookie value (String) to integer
                    visitCount = Integer.parseInt(c.getValue());

                    // Increase login count
                    visitCount++;

                    // Update cookie value
                    c.setValue(String.valueOf(visitCount));

                    // Set cookie expiry (1 day)
                    c.setMaxAge(24 * 60 * 60);

                    // Add updated cookie to response
                    response.addCookie(c);

                    break;
                }
            }
        }

        // If cookie does NOT exist (first login)
        if (visitCount == 0) {
            visitCount = 1;

            // Create new cookie
            Cookie newCookie = new Cookie("loginCount", String.valueOf(visitCount));

            // Set expiry time (1 day)
            newCookie.setMaxAge(24 * 60 * 60);

            // Send cookie to browser
            response.addCookie(newCookie);
        }



        // ================= SESSION ATTRIBUTE (USERNAME) =================
        String username = (String) session.getAttribute("username");
        if (username == null) {
            username = "User";
        }
        // =================================================================


        // ================= SESSION ATTRIBUTE (LAST LOGIN TIME) =================
        String lastLogin = (String) session.getAttribute("lastLoginTime");

        Date currentDate = new Date();
        SimpleDateFormat formatter = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss");
        String currentTime = formatter.format(currentDate);

        // Store current login time in session
        session.setAttribute("lastLoginTime", currentTime);
        


        // ================= SESSION ID =================
        String sessionId = session.getId();



        Calendar cal = Calendar.getInstance();
        int hour = cal.get(Calendar.HOUR_OF_DAY);

        String message = "";
        String slogan = "";

        if (hour < 12) {
            message = "Good Morning";
            slogan = "Start your shopping with amazing deals!";
        } else if (hour < 17) {
            message = "Good Afternoon";
            slogan = "Explore our best collections today!";
        } else if (hour < 21) {
            message = "Good Evening";
            slogan = "Grab your favorites before they are gone!";
        } else {
            message = "Good Night";
            slogan = "Thank you for visiting our store!";
        }

        // ================= HTML OUTPUT =================
        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Login Details</title>");

        out.println("<style>");
        out.println("body{font-family:'Segoe UI',sans-serif;margin:0;height:100vh;display:flex;justify-content:center;align-items:center;background:linear-gradient(to right,#f8fbff,#eef3f9);}");
        out.println(".main-card{width:850px;background:#fff;border-radius:16px;box-shadow:0 10px 30px rgba(0,0,0,0.08);overflow:hidden;}");
        out.println(".header{padding:25px;text-align:center;font-size:26px;font-weight:600;color:#2c3e50;border-bottom:1px solid #e6eaf0;}");
        out.println(".tabs{display:flex;justify-content:center;background:#fafcff;border-bottom:1px solid #e6eaf0;}");
        out.println(".tabs button{padding:16px 35px;background:none;border:none;cursor:pointer;font-size:16px;font-weight:600;color:#1e3a8a;}");
        out.println(".tabs button.active{border-bottom:3px solid #2563eb;color:#2563eb;}");
        out.println(".tab-content{display:none;padding:50px;min-height:250px;text-align:center;}");
        out.println(".tab-content.active{display:block;}");
        out.println("h2{font-size:28px;color:#1e293b;margin-bottom:20px;}");
        out.println("p{font-size:18px;color:#475569;margin:12px 0;}");
        out.println("b{color:#2563eb;font-weight:600;}");
        out.println("</style>");

        out.println("<script>");
        out.println("function openTab(tabName,btn){");
        out.println("var content=document.getElementsByClassName('tab-content');");
        out.println("for(var i=0;i<content.length;i++){content[i].classList.remove('active');}");
        out.println("var tabs=document.querySelectorAll('.tabs button');");
        out.println("tabs.forEach(t=>t.classList.remove('active'));");
        out.println("document.getElementById(tabName).classList.add('active');");
        out.println("btn.classList.add('active');}");
        out.println("window.onload=function(){document.getElementById('defaultOpen').click();}");
        out.println("</script>");

        out.println("</head><body>");

        out.println("<div class='main-card'>");
        out.println("<div class='header'>Login Details</div>");

        out.println("<div class='tabs'>");
        out.println("<button id='defaultOpen' onclick=\"openTab('welcome',this)\">Welcome</button>");
        out.println("<button onclick=\"openTab('visit',this)\">Visits</button>");
        out.println("<button onclick=\"openTab('login',this)\">Login Info</button>");
        out.println("</div>");

        out.println("<div id='welcome' class='tab-content'>");
        out.println("<h2>" + message + ", " + username + "</h2>");
        out.println("<p>" + slogan + "</p>");
        out.println("</div>");

        out.println("<div id='visit' class='tab-content'>");
        out.println("<h2>Visit Information</h2>");
        out.println("<p><b>Total Visits (Cookie):</b> " + visitCount + "</p>");
        out.println("</div>");

        out.println("<div id='login' class='tab-content'>");
        out.println("<h2>Login Details</h2>");

        if (lastLogin == null) {
            out.println("<p><b>Last Login:</b> This is your first login.</p>");
        } else {
            out.println("<p><b>Last Login:</b> " + lastLogin + "</p>");
        }

        out.println("<p><b>Current Login:</b> " + currentTime + "</p>");
        out.println("<p><b>Session ID:</b> " + sessionId + "</p>");
        out.println("</div>");

        out.println("</div>");
        out.println("</body></html>");
    }
}
