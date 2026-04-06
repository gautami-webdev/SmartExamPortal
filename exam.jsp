<%@ page import="java.sql.*,com.exam.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>Exam</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body style="background: #f4f6f9;">

<nav class="navbar navbar-dark bg-primary shadow">
    <div class="container">
        <span class="navbar-brand"> Online Exam</span>
        <span id="timer" class="text-white fw-bold"></span>
    </div>
</nav>

<div class="container mt-4">

<form action="ResultServlet" method="post">

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM questions");

int qno = 1;

while(rs.next()) {
%>

<div class="card mb-4 shadow-sm p-3">
    <h5>Q<%=qno++%>. <%= rs.getString("question") %></h5>

    <div class="form-check">
        <input class="form-check-input" type="radio" name="q<%=rs.getInt("id")%>" value="<%=rs.getString("option1")%>">
        <label class="form-check-label"><%=rs.getString("option1")%></label>
    </div>

    <div class="form-check">
        <input class="form-check-input" type="radio" name="q<%=rs.getInt("id")%>" value="<%=rs.getString("option2")%>">
        <label class="form-check-label"><%=rs.getString("option2")%></label>
    </div>

    <div class="form-check">
        <input class="form-check-input" type="radio" name="q<%=rs.getInt("id")%>" value="<%=rs.getString("option3")%>">
        <label class="form-check-label"><%=rs.getString("option3")%></label>
    </div>

    <div class="form-check">
        <input class="form-check-input" type="radio" name="q<%=rs.getInt("id")%>" value="<%=rs.getString("option4")%>">
        <label class="form-check-label"><%=rs.getString("option4")%></label>
    </div>
</div>

<%
}
%>

<div class="text-center">
    <button class="btn btn-success btn-lg">Submit Exam</button>
</div>

</form>

</div>

<!-- TIMER SCRIPT -->
<script>
let time = 60;

setInterval(function() {
    document.getElementById("timer").innerHTML = "Time " + time + " sec";
    time--;

    if(time <= 0){
        document.forms[0].submit();
    }
}, 1000);
</script>

</body>
</html>