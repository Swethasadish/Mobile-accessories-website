<%
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj != null){
        sessionObj.invalidate();
    }

    Cookie cookie = new Cookie("loggedInUser", "");
    cookie.setMaxAge(0);
    cookie.setPath("/");
    response.addCookie(cookie);

    response.sendRedirect("logi.html");
%>