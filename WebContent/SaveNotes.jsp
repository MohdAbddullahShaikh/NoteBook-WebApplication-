<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Notes App - Menu</title>
<%@include file="css/all_js_css.jsp"%>
<style>
.menu-container {
	display: flex;
	justify-content: center;
	gap: 20px;
	flex-wrap: wrap;
	margin-top: 50px;
}

.card {
	flex: 1 1 280px;
	max-width: 300px;
}
</style>
</head>
<body>

	<div class="container">
		<h1>📒 Notes Menu</h1>

		<div class="menu-container">

		
	
			<!-- Show Notes Card -->
			<div class="card">
		<img src="https://cdn-icons-png.flaticon.com/512/906/906343.png"			alt="Show Notes">
				<div class="card-body">
					<h2 class="card-title">Show Notes</h2>
					<p class="card-text">View, edit, or delete your saved notes.</p>
					<a href="all_Notes.jsp" class="btn btn-danger">📑 Show Notes</a>
				</div>
			</div>

			<!-- More Notes Card -->
			<div class="card">
				<img src="https://cdn-icons-png.flaticon.com/512/1828/1828817.png"
					alt="More Notes">
				<div class="card-body">
					<h2 class="card-title">Add More Notes</h2>
					<p class="card-text">Add new notes.</p>
					<a href="add_notes.jsp" class="btn btn-primary">➕ Add Note</a>
				</div>
			</div>

		</div>
	</div>

</body>
</html>
