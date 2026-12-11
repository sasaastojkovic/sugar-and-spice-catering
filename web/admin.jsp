<%@page import="model.Korisnik" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel</title>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
        <jsp:include page="/header.jsp"/>

    <h2>Admin Panel - Upravljanje korisnicima</h2>

    <%
        Korisnik user = (Korisnik) session.getAttribute("ulogovaniKorisnik");
        if (user != null && user.getUloga() != null && user.getUloga().getUloga_id() == 3) {
    %>
        <h3>Registrovani korisnici</h3>
        <table class="admin-table">
            <tr>
                <th>ID</th>
                <th>Korisnicko ime</th>
                <th>Ime</th>
                <th>Prezime</th>
                <th>Email</th>
                <th>Uloga</th>
                <th></th>
            </tr>
            <%
                List<Korisnik> korisnici = (List<Korisnik>) request.getAttribute("korisnici");
                if (korisnici != null) {
                    for (Korisnik korisnik : korisnici) {
            %>
                <tr>
                    <td><%= korisnik.getKorisnik_id() %></td>
                    <td><%= korisnik.getKorisnicko_ime() %></td>
                    <td><%= korisnik.getIme() %></td>
                    <td><%= korisnik.getPrezime() %></td>
                    <td><%= korisnik.getEmail() %></td>
                    <td>
                        <%
                            if (korisnik.getUloga() != null) {
                                int ulogaId = korisnik.getUloga().getUloga_id();
                                if (ulogaId == 1) {
                                    out.print("Korisnik");
                                } else if (ulogaId == 2) {
                                    out.print("Menadzer");
                                } else if (ulogaId == 3) {
                                    out.print("Admin");
                                }
                            } else {
                                out.print("Nepoznata uloga");
                            }
                        %>
                    </td>
                    <td>
                        <form action="AdminServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="korisnik_id" value="<%= korisnik.getKorisnik_id() %>">
                            <input type="submit" value="Obrisi" class="btn btn-delete" onclick="return confirm('Da li ste sigurni da zelite da obrisete <%= korisnik.getKorisnicko_ime() %>?');">
                        </form>
                    </td>
                </tr>
            <%
                    }
                }
            %>
        </table>

        <h3>Dodaj novog korisnika</h3>
        <div class="form-container">
            <form action="AdminServlet" method="post">
                <input type="hidden" name="action" value="add">
                <label>Korisnicko ime:</label><input type="text" name="korisnickoIme" required><br>
                <label>Lozinka:</label><input type="password" name="sifra" required><br>
                <label>Ime:</label><input type="text" name="ime" required><br>
                <label>Prezimee:</label><input type="text" name="prezime" required><br>
                <label>Email:</label><input type="email" name="email" required><br>
                <label>Uloga</label>
                <select name="uloga_id" required>
                    <option value="1">Korisnik</option>
                    <option value="2">Menadzer</option>
                    <option value="3">Admin</option>
                </select><br>
                <input type="submit" value="Dodaj" class="btn btn-primary">
            </form>
        </div>

        <%
            String error = (String) request.getAttribute("error");
            String success = (String) request.getAttribute("success");
            if (error != null) {
        %>
            <p class="error-msg"><%= error %></p>
        <%
            }
            if (success != null) {
        %>
            <p class="success-msg"><%= success %></p>
        <%
            }
        %>
    <%
        } else {
    %>
        <p class="error-msg">Pristup odbijen. Niste admin.</p>
    <%
        }
    %>
        <jsp:include page="/footer.jsp"/>

</body>
</html>
