<%@ page import="java.util.*,model.Narudzbina" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Sve narudžbine</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="/header.jsp"/>

<h1>Sve narudžbine</h1>

<%
    List<Narudzbina> narudzbine = (List<Narudzbina>) request.getAttribute("narudzbine");
    if (narudzbine == null || narudzbine.isEmpty()) {
%>
    <p class="no-data">Nema nijedne narudžbine.</p>
<%
    } else {
%>
    <table class="admin-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Korisnik</th>
                <th>Datum</th>
                <th>Tip</th>
                <th>Proizvod/Paket</th>
                <th>Cena</th>
            </tr>
        </thead>
        <tbody>
<%
        for (Narudzbina n : narudzbine) {
            String naziv = "";
            String cena = "";

            if ("proizvod".equals(n.getTip()) && n.getProizvod() != null) {
                naziv = n.getProizvod().getIme_proizvoda();
                cena = n.getProizvod().getCena().toString();
            } else if ("paket".equals(n.getTip()) && n.getPaket() != null) {
                naziv = n.getPaket().getIme_paketa();
                cena = n.getPaket().getIznos().toString();
            }
%>
            <tr>
                <td><%= n.getNarudzbina_id() %></td>
                <td><%= n.getKorisnik().getIme() %> <%= n.getKorisnik().getPrezime() %></td>
                <td><%= n.getDatum() %></td>
                <td><%= n.getTip() %></td>
                <td><%= naziv %></td>
                <td><%= cena %></td>
            </tr>
<%
        }
%>
        </tbody>
    </table>
<%
    }
%>
<jsp:include page="/footer.jsp"/>

</body>
</html>
