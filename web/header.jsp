<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Korisnik" %>
<%
    Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    int ulogaId = ulogovani != null ? ulogovani.getUloga().getUloga_id() : 0;
%>
<header class="site-header">
    <div class="container header-flex">
        <div class="logo">
            <a href="<%= request.getContextPath() %>/">Sugar&Spice</a>
        </div>
        <nav class="main-nav">
            <ul>
                <% if (ulogovani == null) { %>
                    <li><a href="<%= request.getContextPath() %>/">Početna</a></li>
                    <li><a href="<%= request.getContextPath() %>/MenuServlet">Meni</a></li>
                    <li><a href="<%= request.getContextPath() %>/PaketServlet">Paketi</a></li>
                    <li><a href="<%= request.getContextPath() %>/login.jsp">Login</a></li>
                    <li><a href="<%= request.getContextPath() %>/registracija.jsp">Registracija</a></li>
                <% } else { %>
                    <li><a href="<%= request.getContextPath() %>/">Početna</a></li>
                    <li><a href="<%= request.getContextPath() %>/MenuServlet">Meni</a></li>
                    <li><a href="<%= request.getContextPath() %>/PaketServlet">Paketi</a></li>

                    <% if (ulogaId == 3) { %>
                        <li><a href="<%= request.getContextPath() %>/admin.jsp">Admin Panel</a></li>
                    <% } %>

                    <li>
                        <a href="<%= request.getContextPath() %>/LogoutServlet">
                            Logout (<%= ulogovani.getKorisnicko_ime() %>)
                        </a>
                    </li>
                <% } %>
            </ul>
        </nav>
    </div>
</header>
