package servlet;

import database.DBUtil;
import model.Korisnik;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private static final String LOGIN_JSP = "/login.jsp";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("ulogovaniKorisnik") != null) {
            Korisnik k = (Korisnik) session.getAttribute("ulogovaniKorisnik");
            preusmeriPoRoli(k.getUloga().getNaziv_uloge().toLowerCase(), req, resp);
            return;
        }
        req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String korisnickoIme = req.getParameter("korisnickoIme");
        String sifra = req.getParameter("sifra");
        boolean errors = false;

        if (korisnickoIme == null || korisnickoIme.trim().isEmpty()) {
            req.setAttribute("greskaKorisnickoIme", "Korisničko ime je obavezno.");
            errors = true;
        } else {
            req.setAttribute("korisnickoImeVrednost", korisnickoIme);
        }

        if (sifra == null || sifra.trim().isEmpty()) {
            req.setAttribute("greskaSifra", "Šifra je obavezna.");
            errors = true;
        }

        if (errors) {
            req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);
            return;
        }

        try {
            Korisnik k = DBUtil.getKorisnikByUsername(korisnickoIme);
            if (k != null && sifra.equals(k.getSifra())) {
                HttpSession session = req.getSession(true);
                session.setAttribute("ulogovaniKorisnik", k);
                session.setAttribute("korisnik_id", k.getKorisnik_id());

                // redirect na prethodnu stranicu ako postoji
                String redirectURL = (String) session.getAttribute("redirectAfterLogin");
                if (redirectURL != null) {
                    session.removeAttribute("redirectAfterLogin");
                    resp.sendRedirect(redirectURL);
                    return;
                }

                // ako ne postoji, po ulozi
                preusmeriPoRoli(k.getUloga().getNaziv_uloge().toLowerCase(), req, resp);
                return;
            }

            req.setAttribute("greska", "Neispravno korisničko ime ili šifra.");
            req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);

        } catch (SQLException ex) {
            log("Login error: " + ex.getMessage(), ex);
            req.setAttribute("greska", "Greška baze: " + ex.getMessage());
            req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);
        }
    }

    private void preusmeriPoRoli(String uloga, HttpServletRequest req, HttpServletResponse resp) throws IOException {
        switch (uloga) {
            case "admin":
                resp.sendRedirect("AdminServlet");
                break;
            case "menadzer":
                resp.sendRedirect("MenadzerServlet");
                break;
            case "korisnik":
            default:
                resp.sendRedirect("index.jsp");
                break;
        }
    }
}
