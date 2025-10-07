<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,java.text.*" isELIgnored="false"%>
 <%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
 <%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%String FirstName=request.getParameter("firstName");
  String LastName=request.getParameter("lastName");
  String Age=request.getParameter("age");
  String PhoneNumber=request.getParameter("phoneNumber");
  String j_date=request.getParameter("joinDate");
  
  Date join_date=null;
  
  SimpleDateFormat format=new SimpleDateFormat("yyyy-MM-dd");
  try
  {
	  Date d=null;
	  d=format.parse(j_date);
	  join_date=d;
  }
  catch(ParseException pe)
  {
	  pe.printStackTrace();
  }
  %>
  
<c:set var="FirstName" value="<%=FirstName%>"></c:set>
<c:set var="LastName" value="<%=LastName%>"></c:set>
<c:set var="Age" value="<%=Age%>"></c:set>
<c:set var="PhoneNumber" value="<%=PhoneNumber%>"></c:set>
<c:set var="join_date" value="<%=join_date%>"></c:set>
  
<sql:setDataSource var="mydb" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/my_schema" user="root" password="Stevak1432@"/>
<sql:update dataSource="${mydb}" var="insert">
insert into employees(FirstName,LastName,Age,PhoneNumber,join_date) values(?,?,?,?,?)
<sql:param value="${FirstName}"/>
<sql:param value="${LastName}"/>
<sql:param value="${Age}"/>
<sql:param value="${PhoneNumber}"/>
<sql:param value="${join_date}"/>

</sql:update>

<H1>Record inserted successfully!!!!!</H1>
  

</body>
</html>