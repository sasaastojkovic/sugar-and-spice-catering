package servlet;

import database.DBKonekcija;
import model.Korisnik;
import model.Proizvod;
import model.Paket;
import model.Narudzbina;
import database.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/MenadzerServlet")
public class MenadzerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Narudzbina> lista = new ArrayList<>();

        String sql = "SELECT n.narudzbina_id, n.datum, n.tip, "
                   + "k.korisnik_id, k.ime AS kime, k.prezime AS kprezime, "
                   + "p.proizvod_id, p.ime_proizvoda, p.opis AS popis, p.cena, "
                   + "pa.paket_id, pa.ime_paketa, pa.opis_paketa, pa.iznos, pa.brojOsoba "
                   + "FROM narudzbine n "
                   + "JOIN korisnik k ON n.korisnik_id = k.korisnik_id "
                   + "LEFT JOIN proizvod p ON n.proizvod_id = p.proizvod_id "
                   + "LEFT JOIN paket pa ON n.paket_id = pa.paket_id "
                   + "ORDER BY n.narudzbina_id DESC";

        try (Connection con = DBKonekcija.getKonekcija();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Korisnik kor = new Korisnik();
                kor.setKorisnik_id(rs.getInt("korisnik_id"));
                kor.setIme(rs.getString("kime"));
                kor.setPrezime(rs.getString("kprezime"));

                Proizvod pr = null;
                if (rs.getInt("proizvod_id") != 0) {
                    pr = new Proizvod();
                    pr.setProizvod_id(rs.getInt("proizvod_id"));
                    pr.setIme_proizvoda(rs.getString("ime_proizvoda"));
                    pr.setOpis(rs.getString("popis"));
                    pr.setCena(rs.getBigDecimal("cena"));
                }

                Paket pa = null;
                if (rs.getInt("paket_id") != 0) {
                    pa = new Paket();
                    pa.setPaket_id(rs.getInt("paket_id"));
                    pa.setIme_paketa(rs.getString("ime_paketa"));
                    pa.setOpis_paketa(rs.getString("opis_paketa"));
                    pa.setIznos(rs.getBigDecimal("iznos"));
                    pa.setBroj_osoba(rs.getInt("brojOsoba"));
                }

                Narudzbina n = new Narudzbina();
                n.setNarudzbina_id(rs.getInt("narudzbina_id"));
                n.setDatum(rs.getTimestamp("datum"));
                n.setTip(rs.getString("tip"));
                n.setKorisnik(kor);
                n.setProizvod(pr);
                n.setPaket(pa);

                lista.add(n);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("narudzbine", lista);
        request.getRequestDispatcher("menadzer.jsp").forward(request, response);

    }
}
