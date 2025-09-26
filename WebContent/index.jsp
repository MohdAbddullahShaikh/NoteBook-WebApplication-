<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notes App - Home</title>
<%@include file="css/all_js_css.jsp"%>
</head>
<body>

    <div class="container">
        <h1>📒 Notes Application</h1>

        <!-- Add Notes Card -->
        <div class="card">
            <img src="https://cdn-icons-png.flaticon.com/512/906/906343.png" alt="Add Notes Icon">
            <div class="card-body">
                <h2 class="card-title">Add Notes</h2>
                <p class="card-text">
                    Quickly create and save your personal or professional notes with ease.
                </p>
                <a href="add_notes.jsp" class="btn btn-primary">➕ Add Note</a>
            </div>
        </div>

        <!-- Show Notes Card -->
        <div class="card">
            <img src="https://cdn-icons-png.flaticon.com/512/1827/1827951.png" alt="Show Notes Icon">
            <div class="card-body">
                <h2 class="card-title">Show Notes</h2>
                <p class="card-text">
                    Browse through your saved notes, update or delete them anytime.
                </p>
                <a href="all_Notes.jsp" class="btn btn-danger">📑 Show Notes</a>
            </div>
        </div>
    </div>

</body>
</html>
