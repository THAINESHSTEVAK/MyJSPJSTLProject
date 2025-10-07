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
  String FirstName=request.getParameter("firstName");
  String LastName=request.getParameter("lastName");
  String age=request.getParameter("age");
  
  int Age=0;
  if(age!=null && !age.isEmpty())
  {
	  try
	  {
		  Age=Integer.parseInt(age);
	  }
	  catch(NumberFormatException nf)
	  {
		  nf.printStackTrace();
	  }
  }
  String PhoneNumber=request.getParameter("phoneNumber");
  String j_date=request.getParameter("joinDate");
  
  
  
  String[] myField=request.getParameterValues("myField");
  
  ArrayList<String> myFieldList=new ArrayList<String>();
  try
  {
	  for(String str:myField)
	  {
		  myFieldList.add(str);
	  }
  }
  catch(NullPointerException npe)
  {
	  npe.printStackTrace();
  }
  request.setAttribute("myFieldlist",myField);
  
  Date join_date=null;
  if(j_date!=null && !j_date.trim().isEmpty())
  {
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
	  
  }
  
%>
<c:set var="id" value="<%=id%>"></c:set>
<c:set var="FirstName" value="<%=FirstName%>"></c:set>
<c:set var="LastName" value="<%=LastName%>"></c:set>
<c:set var="Age" value="<%=Age%>"></c:set>
<c:set var="PhoneNumber" value="<%=PhoneNumber%>"></c:set>
<c:set var="join_date" value="<%=join_date%>"></c:set>


<sql:setDataSource var="mydb" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/my_schema" user="root" password="Stevak1432@"/>


<c:forEach var="tableColumn" items="${myFieldlist}">

<c:choose>
	<c:when test="${tableColumn.equals('FirstName')}">
		<sql:update dataSource="${mydb}" var="update">
			<c:set var="myvalue" value="${FirstName}"/>
			UPDATE employees SET FirstName=? where id=?
			<sql:param value="${myvalue}"/>
			<sql:param value="${id}"/>
	   </sql:update>
   </c:when>
   
	<c:when test="${tableColumn.equals('LastName')}">
	   <sql:update dataSource="${mydb}" var="update">
			<c:set var="myvalue" value="${LastName}"/>
			UPDATE employees SET LastName=? where id=?
			<sql:param value="${myvalue}"/>
			<sql:param value="${id}"/>
	   </sql:update>
	</c:when>
	
	<c:when test="${tableColumn.equals('Age')}">
	   <sql:update dataSource="${mydb}" var="update">
			<c:set var="myvalue" value="${Age}"/>
			UPDATE employees SET Age=? where id=?
			<sql:param value="${myvalue}"/>
			<sql:param value="${id}"/>
	   </sql:update>
	</c:when>
	
<c:when test="${tableColumn.equals('PhoneNumber')}">
		<sql:update dataSource="${mydb}" var="update">
			<c:set var="myvalue" value="${PhoneNumber}"/>
			UPDATE employees SET PhoneNumber=? where id=?
			<sql:param value="${myvalue}"/>
			<sql:param value="${id}"/>
		</sql:update>
</c:when>
<c:when test="${tableColumn.equals('join_date')}">
		<sql:update dataSource="${mydb}" var="update">
		    <c:set var="myvalue" value="${join_date}"/>
		    UPDATE employees SET join_date=? where id=?
			<sql:param value="${myvalue}"/>
			<sql:param value="${id}"/>
	   </sql:update>
</c:when>

</c:choose>

</c:forEach>


<div id="outer">
<h1>Your Record Updated Successfully</h1>
<a href="index.jsp"><button class="btn btn-danger"><i class="bi bi-arrow-left-circle-fill" style="margin-right: 2px"></i>goBack</button></a>
</div>



</body>
</html>