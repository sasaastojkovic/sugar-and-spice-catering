package servlet;
import database.DBUtil;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import model.Korisnik;
import model.Narudzbina;
import model.Paket;
import model.Uloga;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Korisnik> korisnici = DBUtil.getSviKorisnici();
            request.setAttribute("korisnici", korisnici);

            List<Narudzbina> narudzbine = DBUtil.getSveNarudzbine();
            request.setAttribute("narudzbine", narudzbine);

            List<Paket> paketi = DBUtil.getSviPaketi();
            request.setAttribute("paketi", paketi);

            request.getRequestDispatcher("admin.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Greška pri učitavanju admin panela: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("add".equalsIgnoreCase(action)) {
            // Dodavanje korisnika
            String korisnickoIme = request.getParameter("korisnickoIme");
            String sifra = request.getParameter("sifra");
            String ime = request.getParameter("ime");
            String prezime = request.getParameter("prezime");
            String email = request.getParameter("email");
            int ulogaId = Integer.parseInt(request.getParameter("uloga_id"));

            Korisnik novi = new Korisnik();
            novi.setKorisnicko_ime(korisnickoIme);
            novi.setSifra(sifra);
            novi.setIme(ime);
            novi.setPrezime(prezime);
            novi.setEmail(email);

            Uloga u = new Uloga();
            u.setUloga_id(ulogaId);
            novi.setUloga(u);

            try {
                DBUtil.addKorisnik(novi);
                response.sendRedirect("AdminServlet");
                return;
            } catch (SQLException ex) {
                ex.printStackTrace();
                request.setAttribute("error", "Greška pri dodavanju korisnika: " + ex.getMessage());
                doGet(request, response); // ponovo prikaži stranicu
            }

        } else if ("delete".equalsIgnoreCase(action)) {
            // Brisanje korisnika
            try {
                int korisnikId = Integer.parseInt(request.getParameter("korisnik_id"));
                DBUtil.deleteKorisnik(korisnikId);
                response.sendRedirect("AdminServlet");
                return;
            } catch (SQLException ex) {
                ex.printStackTrace();
                request.setAttribute("error", "Greška pri brisanju korisnika: " + ex.getMessage());
                doGet(request, response);
            }
        } else {
            doGet(request, response);
        }
    }
}
