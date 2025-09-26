<%@page import="in.thrivesup.dto.Note"%>
<%@page import="java.util.List"%>
<%@page import="org.hibernate.Query"%>
<%@page import="in.thrivesup.connection.FactoryProvider"%>
<%@page import="org.hibernate.Session"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>

<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>All Notes</title>


<%@include file="css/all_js_css.jsp"%>
</head>
<body>
	<div class="container">
		<%@include file="navbar.jsp"%>
		<br>
		<h1>ALL NOTES :</h1>
	
		<%
			Session s = FactoryProvider.getSessionFactory().openSession();

			Query q = s.createQuery("from Note");
			List<Note> l = q.list();

			for (Note n : l) {
		%>

		<div class="card">
			<img class = "card-img-top m-4 mx-auto" style="max-width: 100px" src="img/note.png" class="card-img-top" alt="...">
			<div class="card-body px-5">
				<h5 class="card-title"><%= n.getTitle() %></h5>
				<p class="card-text"><%= n.getContent() %></p>
			<div class = "container text-center">
			<a href="deleteClt?note_id=<%= n.getId() %>" class="btn btn-danger">Delete</a>
			<a href="edit.jsp?note_id=<%=n.getId()%>" class="btn btn-primary">Update</a>
			</div>
			</div>
		</div>
		<br>
		<%
			}

			s.close();
		%>

		
	
		
	</div>



</body>
</html>