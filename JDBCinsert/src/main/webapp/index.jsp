<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,java.text.*,sl314.mydata.*,java.sql.*,myThreads.*" isELIgnored="false"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%> 
<html>
<head>
<link rel="stylesheet" href="index.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

<!-- jQuery library -->
<script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>

<!-- Popper JS -->
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>

<!-- Latest compiled JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>


 
</head>
<body>

<div id="process">
    <header>Employee Info</header>
    <button onclick="insert()">Insert</button>
    <button onclick="select()">select</button>
    <button onclick="update()">update</button>
    <button onclick="Delete()">delete</button>
</div>

<div id="outer">

<header>Employee Insertion</header>
 
	 <div class="labels">
		 <ul>
		     <li><label>First Name</label></li>
		     <li><label>Last Name&nbsp;</label></li>
		     <li><label>Age&nbsp;</label></li>
		     <li><label>Phone Number&nbsp;</label></li>
		     <li><label>Join Date&nbsp;</label></li>
		 </ul>
	 </div>
	 <div class="inputs" id="inputs">
		 <form action="Insertion.jsp" method="post">
		    <input type="text" class="form-control" id="fname" name="firstName" placeholder="first name">
	        <input type="text" class="form-control" id="lname" name="lastName" placeholder="last name">
	        <input type="text" class="form-control" id="age" name="age" placeholder="age">
		    <input type="text" class="form-control" id="phone" name="phoneNumber" placeholder="phone number">
		    <input type="Date" class="form-control" id="date" name="joinDate" placeholder="join date">
		    <input class="btn btn-primary" type="submit" value="insert" onclick="insertValidation(event)">
		</form> 
		<span id="spanMsg"></span>
	 </div>
   
     <button class="btn btn-danger"onclick="goBack()"><i class="bi bi-arrow-left-circle-fill"></i><span>go back</span></button>
</div>

<!--  select -->
<div id="outer2">
	
	<table>
	<tr>
	    <th>Id</th>
		<th>FirstName</th>
		<th>LastName</th>
		<th>Age</th>
		<th>PhoneNumber</th>
		<th>Join_Date</th>
	</tr>
  <%
  GetData g=(GetData)application.getAttribute("myResults");
  ResultSet rs=g.returnResultSet();
	while(rs.next())
  {
   %>
   <tr>
            <td><%=rs.getInt(1)%></td>
            <td><%=rs.getString(2)%></td>
            <td><%=rs.getString(3)%></td>
            <td><%=rs.getInt(4) %></td>
            <td><%=rs.getString(5) %></td>
            <td><%=rs.getDate(6)%></td>
        </tr>
   <%} %> 
    
	</table>
	
	<button class="btn btn-danger"><a href="index.jsp" style="color: white;text-decoration: none;"><i class="bi bi-arrow-left-circle-fill"></i>go Back</a></button>
		    
</div>	
<!-- update div -->

<div id="outer1">

<header>Employee Insertion</header>
 
	 <div class="labels1">
		 <ul>
		     <li><label>Id</label></li>
		     <li><label>First Name</label></li>
		     <li><label>Last Name</label></li>
		     <li><label>Age</label></li>
		     <li><label>Phone Number</label></li>
		     <li><label>Join Date</label></li>
		 </ul>
	 </div>
	 <div class="inputs1">
	 
<sql:setDataSource var="mydb" driver="com.mysql.cj.jdbc.Driver"  url="jdbc:mysql://localhost:3306/my_schema" user="root" password="Stevak1432@"/>
<sql:query dataSource="${mydb}" var="ids">
  select id from employees
</sql:query>
		 <form action="EmployeeUpdate.jsp" method="GET">
		    <select class="form-control" name="id">
		         <c:forEach var="myId" items="${ids.rows}">
		                <option value="${myId.id}">${myId.id}</option>
		         </c:forEach>
		    </select><input type="checkbox" class="form-control" disabled>
		    <input type="checkbox" class="form-control" name="myField" value="FirstName" id="firstname"><input type="text" class="form-control" name="firstName" placeholder="first name" id="f_name">
	        <input type="checkbox" class="form-control" name="myField" value="LastName"  id="lastname"><input type="text" class="form-control" name="lastName" placeholder="last name"  id="l_name">
	        <input type="checkbox" class="form-control" name="myField" value="Age" id="Age"><input type="text" class="form-control" name="age" placeholder="age" id="emp_age">
		    <input type="checkbox" class="form-control" name="myField" value="PhoneNumber" id="phone_Number"><input type="text" class="form-control" name="phoneNumber" placeholder="phone number" id="p_Number">
		    <input type="checkbox" class="form-control" name="myField" value="join_date" id="j_date"><input type="Date" class="form-control" name="joinDate" placeholder="join date" id="jdate">
		    
		    <input class="btn btn-primary" type="submit" value="update" onclick="validation(event)">
		    <span id="error"></span>
		</form> 
		
	 </div>
	  

     <button class="btn btn-danger"onclick="goBack()"><i class="bi bi-arrow-left-circle-fill"></i>go back</button>
</div>


<div id="outer3">

<header>Employee Delete</header>
 
	 <div class="labels">
		 <ul>
		     <li><label>Id</label></li>
		     <li><label>First Name</label></li>
		     <li><label>Last Name&nbsp;</label></li>
		     <li><label>Age&nbsp;</label></li>
		     <li><label>Phone Number&nbsp;</label></li>
		     <li><label>Join Date&nbsp;</label></li>
		 </ul>
	 </div>
	 <div class="inputs">
	 <sql:setDataSource var="mydb" driver="com.mysql.cj.jdbc.Driver"  url="jdbc:mysql://localhost:3306/my_schema" user="root" password="Stevak1432@"/>
<sql:query dataSource="${mydb}" var="ids">
  select * from employees
</sql:query>
		 <form action="EmployeeDelete.jsp" method="post">
		      <select class="form-control" name="id">
		         <c:forEach var="myId" items="${ids.rows}">
		                <option value="${myId.id}">${myId.id}</option>
		         </c:forEach>
		      </select>
		    <input type="text" class="form-control" name="firstName" placeholder="first name" disabled>
	        <input type="text" class="form-control" name="lastName" placeholder="last name"disabled>
	        <input type="text" class="form-control" name="age" placeholder="age"disabled>
		    <input type="text" class="form-control" name="phoneNumber" placeholder="phone number"disabled>
		    <input type="Date" class="form-control" name="joinDate" placeholder="join date"disabled>
		    <input class="btn btn-primary" type="submit" value="delete">
		</form> 
	 </div>
	 
	 

     <button class="btn btn-danger"onclick="goBack()"><i class="bi bi-arrow-left-circle-fill"></i><span>go back</span></button>
</div>



<script>
  function insert()
  {
    let process=document.getElementById("process");
    let outer=document.getElementById("outer");
    
    process.style.display="none";
    outer.style.display="block";
}
  function insertValidation(event)
  {
      let inputs=document.getElementById("inputs")
      
	  let isValid=true
	  
	  let firstName=document.getElementById("fname").value
	  let lastName=document.getElementById("lname").value
	  let age=document.getElementById("age").value
	  let phoneNumber=document.getElementById("phone").value
	  let join_date=document.getElementById("date").value
	  
	  let spanMsg=document.getElementById("spanMsg")
	  let text="";
	  
	  if(firstName!="" && lastName!="" && age!="" && phoneNumber!="" && join_date!="")
		  {
                isValid=true
          }
	  else
		  {
		  spanMsg.style.color="red"
	 if(firstName==="" && lastName==="" && age==="" && phoneNumber==="" && join_date==="")
		 {

		   text="* enter above information"
		   isValid=false

		 }
		 
		  else
			  {
                 
			  if(firstName==="")
			  {
			  text="* Enter FirstName"
				  isValid=false
			  }
		  else if(lastName==="")
		  {
               text="* Enter LastName"
            	   isValid=false
           }
		  else if(age==="")
			   {
                 text="* Enter your Age"
                	 isValid=false
				}
		  else if(phoneNumber==="")
			  {
                 text="* Enter your phone Number"
                	 isValid=false
			  }
		  else if(join_date==="")
		  {
                 text="* give your join_date"
                	 isValid=false
                 
		  }
               }
			  
		  }

	  spanMsg.innerHTML=text
	  
	  if(!isValid)
		  {
            event.preventDefault();
		  }
}
  function select()
  {
    let process=document.getElementById("process");
    let outer2=document.getElementById("outer2");
    
    process.style.display="none";
    outer2.style.display="block";
}

  function goBack()
  {
    let process=document.getElementById("process");
    let outer=document.getElementById("outer");
    let outer1=document.getElementById("outer1");
    let outer3=document.getElementById("outer3");
    
    process.style.display="block";
    outer.style.display="none";
    outer1.style.display="none";
    outer3.style.display="none";
}
  function update()
  {
    let process=document.getElementById("process");
    let outer1=document.getElementById("outer1");
    
    process.style.display="none";
    outer1.style.display="block";
}
  function validation(event)
  {
 
    
	let  isValid=true
   
   
   let fname=document.getElementById("f_name")
  
   let lname=document.getElementById("l_name")
   let age=document.getElementById("emp_age")
   let phone=document.getElementById("p_Number")
   let date=document.getElementById("jdate")
   let errormsg=document.getElementById("error")
   
   alert(phone.value+date.value)
   
   let text;
   
   let checkboxes = document.querySelectorAll('input[name="myField"]:checked');
   
   if(checkboxes.length<1 && checkboxes.length===0)
	   {
	   errormsg.style.display="block"
           errormsg.style.fontSize="15"
           text="* Please select one"
           errormsg.innerHTML=text;
	        isValid=false
	   }
   else
	   {
	   checkboxes.forEach((checkbox)=>
	   {
	       if(((checkbox.value).toLowerCase()==="firstname" && fname.value.trim()!="") && ((checkbox.value).toLowerCase()==="lastname" && lname.value.trim()!="") && ((checkbox.value).toLowerCase()==="age" && age.value.trim()!="") && ((checkbox.value).toLowerCase()==="phonenumber" && phone.value.trim()!="") && ((checkbox.value).toLowerCase()==="join_date" && date.value.trim()===""))
	    	   {
               isValid=true
	    	   }
	       else
	    	   {
             
	    	   if((checkbox.value).toLowerCase()==="firstname" && fname.value.trim()==="")
			   {
			         errormsg.style.display="block"
		             errormsg.style.fontSize="15"
		             text="* Enter the "+checkbox.value
		             errormsg.innerHTML=text;
	                 isValid=false	
	             
	           
	            
			   }
		   else if((checkbox.value).toLowerCase()==="lastname" && lname.value.trim()==="")
		       {
			         errormsg.style.display="block"
		             errormsg.style.fontSize="15"
		             text="* Enter the "+checkbox.value
		             errormsg.innerHTML=text;
			         isValid=false	
	               
	             
	             
			   }
		   else if((checkbox.value).toLowerCase()==="age" && age.value.trim()==="")
			   {
			   errormsg.style.display="block"
		             errormsg.style.fontSize="15"
		             text="* Enter the "+checkbox.value
		             errormsg.innerHTML=text;
			   isValid=false	
	              
	             
			   }
		   else if((checkbox.value).toLowerCase()==="phonenumber" && phone.value.trim()==="")
		   {
		   errormsg.style.display="block"
	             errormsg.style.fontSize="15"
	             text="* Enter the "+checkbox.value
	             errormsg.innerHTML=text;
		   isValid=false	
	          
	         
		   }
		   else if((checkbox.value).toLowerCase()==="join_date" && date.value.trim()==="")
		   {
		   errormsg.style.display="block"
	             errormsg.style.fontSize="15"
	             text="* Enter the "+checkbox.value
	             errormsg.innerHTML=text;
		          isValid=false	
	          
	          
		   }
		 
		   else
			   {
	               isValue=true
	}

	    	   }
		   
		  
	     	
	});
       }
   
  
   if(!isValid)
	   {
         event.preventDefault();
       }
   
 
   
  }
  
  
  function Delete()
  {
    let process=document.getElementById("process");
    let outer3=document.getElementById("outer3");
    
    process.style.display="none";
    outer3.style.display="block";
}
</script>



</body>
</html>
