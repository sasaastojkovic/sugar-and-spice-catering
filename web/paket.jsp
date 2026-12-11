<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Paketi - Sugar&Spice</title>
        <link rel="stylesheet" href="css/style.css"> 
    </head>
    <body>

        <jsp:include page="/header.jsp"/>

        <section>
            <div class="container">
                <h1>Naši paketi</h1>
                <%
                    if ("1".equals(request.getParameter("success"))) {
                %>
                <p class="success-msg" style="text-align:center;">Uspešno ste naručili paket!</p>
                <%
                    }
                    if ("1".equals(request.getParameter("error"))) {
                %>
                <p class="error-msg" style="text-align:center;">Greška prilikom naručivanja paketa.</p>
                <%
                    }
                %>
                <%
                    Connection conn = null;
                    PreparedStatement stmt = null;
                    ResultSet rs = null;

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        String url = "jdbc:mysql://localhost:3306/sands";
                        String user = "root";
                        String pass = "";

                        conn = DriverManager.getConnection(url, user, pass);
                        String sql = "SELECT * FROM paket";
                        stmt = conn.prepareStatement(sql);
                        rs = stmt.executeQuery();

                        boolean hasData = false;
                %>

                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Naziv paketa</th>
                            <th>Opis</th>
                            <th>Cena (RSD)</th>
                            <th>Broj osoba</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            while (rs.next()) {
                                hasData = true;
                        %>
                        <tr>
                            <td><%= rs.getString("ime_paketa")%></td>
                            <td><%= rs.getString("opis_paketa").replaceAll("\\r?\\n", "<br>")%></td>
                            <td><%= rs.getDouble("iznos")%></td>
                            <td><%= rs.getInt("brojOsoba")%></td>
                            <td>
                                <form action="PaketServlet" method="post">
                                    <input type="hidden" name="paket_id" value="<%= rs.getInt("paket_id")%>">
                                    <button type="submit" class="btn-naruci">Naruči</button>
                                </form>
                            </td>
                        </tr>
                        <%
                            }
                            if (!hasData) {
                        %>
                        <tr>
                            <td colspan="5" class="no-data">Trenutno nema dostupnih paketa.</td>
                        </tr>
                        <%
                                }
                            } catch (Exception e) {
                                out.println("<p class='no-data'>Greška: " + e.getMessage() + "</p>");
                            } finally {
                                try {
                                    if (rs != null) {
                                        rs.close();
                                    }
                                } catch (Exception e) {
                                }
                                try {
                                    if (stmt != null) {
                                        stmt.close();
                                    }
                                } catch (Exception e) {
                                }
                                try {
                                    if (conn != null) {
                                        conn.close();
                                    }
                                } catch (Exception e) {
                                }
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </section>

        <jsp:include page="/footer.jsp"/>

    </body>
</html>
