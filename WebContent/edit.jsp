<%@page import="org.hibernate.Query"%>
<%@page import="in.thrivesup.dto.Note"%>
<%@page import="in.thrivesup.connection.FactoryProvider"%>
<%@page import="org.hibernate.Session"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add Notes</title>
<%@include file="css/all_js_css.jsp"%>
</head>
<body>
	<div class="container">
		<%@include file="navbar.jsp"%>
		<br>
		<h1>Update your Note :</h1>
		<br>
		
		<%
		int id = Integer.parseInt(request.getParameter("note_id").trim());
		Session s = FactoryProvider.getSessionFactory().openSession();
		Note n = (Note)s.get(Note.class, id);
		%>
		<!-- This is add form -->
		<form action="UpdateNoteClt" method="post">
		
		<input value= <%= n.getId() %> name = "id"/>

			<div class="mb-3">
				<label for="title" class="form-label">Note Title</label> <input
					required type="text" class="form-control" id="title" name="title"
					aria-describedby="emailHelp"
					value="<%= n.getTitle() %>>"
					>
			</div>

			<div class="mb-3">
				<label for="note" class="form-label">Note Content</label>
				<textarea name="content" style="height: 300px" id="note" required
					placeholder="Enter your content" class="form-control">
					<%=n.getContent() %>
					</textarea>
			</div>

			<div class="container text-center">
				<button type="submit" class="btn btn-primary">Save update</button>
			</div>

		</form>

	</div>



</body>
</html>