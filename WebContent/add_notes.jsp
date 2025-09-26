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
		<h1>Please fill your note detail</h1>
		<br>
		<!-- This is add form -->
		<form action="SaveNoteClt" method="post">
		
			<div class="mb-3">
				<label for="title" class="form-label">Note Title</label> <input required  type="text" class="form-control"
					id="title" name="title" aria-describedby="emailHelp" >
			</div>
			
			<div class="mb-3">
				<label for="note" class="form-label">Note Content</label> 
				<textarea name = "content" style="height: 300px"  id = "note" required  placeholder ="Enter your content" class="form-control"></textarea>
			</div>
			
			<div class="container text-center">
			<button type="submit" class="btn btn-primary">Submit</button>
			</div>
			
		</form>

	</div>



</body>
</html>