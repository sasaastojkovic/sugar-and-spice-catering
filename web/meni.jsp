<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Meni proizvoda</title>
    <link rel="stylesheet" href="css/style.css" />
</head>
<body>
        <jsp:include page="/header.jsp"/>

    <div class="menu-wrapper">
        <h2>Meni proizvoda</h2>
        <%
                    if ("1".equals(request.getParameter("success"))) {
                %>
                <p class="success-msg" style="text-align:center;">Uspešno ste naručili proizvod!</p>
                <%
                    }
                    if ("1".equals(request.getParameter("error"))) {
                %>
                <p class="error-msg" style="text-align:center;">Greška prilikom naručivanja proizvoda.</p>
                <%
                    }
                %>
        <div class="menu-highlights">
            
        <%
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sands", "root", ""); 

                String sql = "SELECT * FROM proizvod ORDER BY ime_proizvoda";
                ps = conn.prepareStatement(sql);
                rs = ps.executeQuery();

                while (rs.next()) {
                    int proizvodId = rs.getInt("proizvod_id");
        %>
            <div class="menu-item">
                <h3><%= rs.getString("ime_proizvoda") %></h3>
                <p><%= rs.getString("opis") %></p>
                <p class="cena">Cena: <%= rs.getDouble("cena") %> RSD</p>
                <form method="post" action="MenuServlet">
                    <input type="hidden" name="proizvod_id" value="<%= proizvodId %>" />
                    <button type="submit" class="btn-naruci">Naruči</button>
                </form>
            </div>
        <%
                }
            } catch (Exception e) {
                out.println("<p class='no-data'>Greška: " + e.getMessage() + "</p>");
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception ignore) {}
                try { if (ps != null) ps.close(); } catch (Exception ignore) {}
                try { if (conn != null) conn.close(); } catch (Exception ignore) {}
            }
        %>
        </div>
    </div>
            <jsp:include page="/footer.jsp"/>

</body>
</html>
