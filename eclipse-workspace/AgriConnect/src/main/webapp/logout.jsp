<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // १. चालू असलेले सर्व सेशन नष्ट करणे
    session.removeAttribute("userId");
    session.removeAttribute("userName");
    session.removeAttribute("userRole");
    session.invalidate(); 

    // २. लॉगिन पेजवर पाठवणे
    response.sendRedirect("MarketPlace.jsp");
%>