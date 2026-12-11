package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/PaketServlet")
public class PaketServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer korisnikId = (session != null) ? (Integer) session.getAttribute("korisnik_id") : null;

        if (korisnikId == null) {
            session = request.getSession(true);
            session.setAttribute("redirectAfterLogin", "paket.jsp");
            response.sendRedirect("login.jsp");
            return;
        }

        int paketId = Integer.parseInt(request.getParameter("paket_id"));

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sands", "root", "");

            String sql = "INSERT INTO narudzbine (korisnik_id, proizvod_id, tip, paket_id) VALUES (?, NULL, 'paket', ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, korisnikId);
            stmt.setInt(2, paketId);
            stmt.executeUpdate();

            response.sendRedirect("paket.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("paket.jsp?error=1");

        } finally {
            try {
                if (stmt != null) {
                    stmt.close();
                }
            } catch (Exception ignored) {
            }
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (Exception ignored) {
            }
        }

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("paket.jsp");
    }
}
