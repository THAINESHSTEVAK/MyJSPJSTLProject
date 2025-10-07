<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,java.text.*" isELIgnored="false"%>
 <%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
 <%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%> 
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

<!-- jQuery library -->
<script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>

<!-- Popper JS -->
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>

<!-- Latest compiled JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>


<meta charset="UTF-8">
<title>Insert title here</title>

<style>
 #outer
 {
  margin: auto;
  margin-top: 30px;
  width: 40%;
  height: 180px;
  padding-top: 1%;
  background-color: white ;
  box-shadow: 2px 2px 10px 2px grey;
  text-align: center;
  box-sizing: border-box;
 }
 #outer>h1
 { 
   font-size: 20;
   color: green;
   
 }
 #outer button
  {
   margin-top: 3px;
   transition: transform 1s ease;
  }
  #outer button:hover
  {
   transform: scale(1.02);
   
  }
</style>
</head>
<body>

<%
  String id=request.getParameter("id");
%>
<c:set var="id" value="<%=id%>"></c:set>
<sql:setDataSource var="mydb" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/my_schema" user="root" password="Stevak1432@"/>
<sql:update dataSource="${mydb}" var="update">
delete from employees where id=?
<sql:param value="${id}"/>
</sql:update>

<div id="outer">
<h1>Your Record Deleted Successfully</h1>
<a href="index.jsp"><button class="btn btn-danger"><i class="bi bi-arrow-left-circle-fill" style="margin-right: 2px"></i>goBack</button></a>
</div>

</body>
</html>