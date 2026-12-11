<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <title>Registracija</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">

</head>
<body>
        <jsp:include page="/header.jsp"/>

<div class="form-container">
    <h2>Registracija korisnika</h2>

    <% if (request.getAttribute("greska") != null) { %>
        <p class="error-msg" style="text-align:center;"><%= request.getAttribute("greska") %></p>
    <% } %>

    <form method="post" action="RegistracijaServlet">
        <div class="form-group">
            <label for="ime">Ime</label>
            <input type="text" name="ime" id="ime" required>
        </div>
        <div class="form-group">
            <label for="prezime">Prezime</label>
            <input type="text" name="prezime" id="prezime" required>
        </div>
        <div class="form-group">
            <label for="email">Email adresa</label>
            <input type="email" name="email" id="email" required>
        </div>
        <div class="form-group">
            <label for="username">Korisničko ime</label>
            <input type="text" name="username" id="username" required>
        </div>
        <div class="form-group">
            <label for="sifra">Lozinka</label>
            <input type="password" name="sifra" id="sifra" required>
        </div>

        <button type="submit">Registruj se</button>
    </form>

    <div class="back-link">
        <p>Već imate nalog? <a href="login.jsp">Prijavite se</a></p>
    </div>
</div>
        <jsp:include page="/footer.jsp"/>

</body>
</html>
