<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <title>Prijava | Sugar&Spice</title>
</head>
<body>

<jsp:include page="/header.jsp"/>

<div class="login-wrapper">
    <h2>Prijava korisnika</h2>

    <% if (request.getAttribute("greska") != null) { %>
        <p class="error-msg" style="text-align:center;"><%= request.getAttribute("greska") %></p>
    <% } %>

    <form method="post" action="LoginServlet">
        <div class="form-group">
            <label for="korisnickoIme">Korisničko ime</label>
            <input type="text" name="korisnickoIme" id="korisnickoIme"
                   value="<%= request.getAttribute("korisnickoImeVrednost") != null ? request.getAttribute("korisnickoImeVrednost") : "" %>">
            <div class="error-msg"><%= request.getAttribute("greskaKorisnickoIme") != null ? request.getAttribute("greskaKorisnickoIme") : "" %></div>
        </div>

        <div class="form-group">
            <label for="sifra">Lozinka</label>
            <input type="password" name="sifra" id="sifra">
            <div class="error-msg"><%= request.getAttribute("greskaSifra") != null ? request.getAttribute("greskaSifra") : "" %></div>
        </div>

        <button type="submit">Prijavi se</button>
    </form>

    <div class="register-link">
        <p>Nemate nalog? <a href="registracija.jsp">Registrujte se</a></p>
    </div>
</div>

<jsp:include page="/footer.jsp"/>

</body>
</html>
