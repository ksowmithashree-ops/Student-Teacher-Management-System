<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    session.invalidate();
%>
<script>alert("Logged Out");location.href='index.jsp';</script>