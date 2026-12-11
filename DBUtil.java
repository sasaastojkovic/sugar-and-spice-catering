package database;

import model.Korisnik;
import model.Proizvod;
import model.Uloga;
import model.Narudzbina;
import model.Paket;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DBUtil {

    public static Korisnik getKorisnikByUsername(String korisnickoIme) throws SQLException {
        String sql = "SELECT k.*, u.uloga_id, u.naziv_uloge FROM korisnik k JOIN uloga u ON k.uloga_id = u.uloga_id WHERE k.korisnickoIme = ?";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, korisnickoIme);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Uloga uloga = new Uloga(rs.getInt("uloga_id"), rs.getString("naziv_uloge"));
                    Korisnik k = new Korisnik();
                    k.setKorisnik_id(rs.getInt("korisnik_id"));
                    k.setKorisnicko_ime(rs.getString("korisnickoIme"));
                    k.setSifra(rs.getString("sifra"));
                    k.setIme(rs.getString("ime"));
                    k.setPrezime(rs.getString("prezime"));
                    k.setEmail(rs.getString("email"));
                    k.setUloga(uloga);
                    return k;
                }
            }
        }
        return null;
    }

       public static List<Korisnik> getSviKorisnici() throws SQLException {
        List<Korisnik> lista = new ArrayList<>();

        String sql = "SELECT k.korisnik_id, k.korisnickoIme, k.sifra, k.ime, k.prezime, k.email, "
                   + "u.uloga_id, u.naziv_uloge "
                   + "FROM korisnik k "
                   + "JOIN uloga u ON k.uloga_id = u.uloga_id";

        try (Connection conn = DBKonekcija.getKonekcija();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                // Kreiranje uloge
                Uloga u = new Uloga();
                u.setUloga_id(rs.getInt("uloga_id"));
                u.setNaziv_uloge(rs.getString("naziv_uloge"));

                // Kreiranje korisnika
                Korisnik k = new Korisnik();
                k.setKorisnik_id(rs.getInt("korisnik_id"));
                k.setKorisnicko_ime(rs.getString("korisnickoIme"));
                k.setSifra(rs.getString("sifra"));
                k.setIme(rs.getString("ime"));
                k.setPrezime(rs.getString("prezime"));
                k.setEmail(rs.getString("email"));
                k.setUloga(u);

                lista.add(k);
            }
        }

        return lista;
    }
       
       // Dodaj korisnika
public static void addKorisnik(Korisnik k) throws SQLException {
    String sql = "INSERT INTO korisnik(korisnickoIme, sifra, ime, prezime, email, uloga_id) VALUES (?, ?, ?, ?, ?, ?)";
    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, k.getKorisnicko_ime());
        ps.setString(2, k.getSifra());
        ps.setString(3, k.getIme());
        ps.setString(4, k.getPrezime());
        ps.setString(5, k.getEmail());
        ps.setInt(6, k.getUloga().getUloga_id());
        ps.executeUpdate();
    }
}

// Obriši korisnika po ID-u
public static void deleteKorisnik(int korisnikId) throws SQLException {
    String sql = "DELETE FROM korisnik WHERE korisnik_id=?";
    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, korisnikId);
        ps.executeUpdate();
    }
}

    public static List<Korisnik> readAllKorisnici() throws Exception {
    List<Korisnik> lista = new ArrayList<>();
    String sql = "SELECT k.*, u.naziv_uloge FROM korisnik k JOIN uloga u ON k.uloga_id = u.uloga_id";

    try (
        Connection conn = DBKonekcija.getKonekcija();
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()) {
        
        while (rs.next()) {
            Uloga uloga = new Uloga(
                rs.getInt("uloga_id"),
                rs.getString("naziv_uloge")
            );

            Korisnik k = new Korisnik(
                rs.getInt("korisnik_id"),
                rs.getString("korisnickoIme"),
                rs.getString("sifra"),
                rs.getString("ime"),
                rs.getString("prezime"),
                rs.getString("email"),
                uloga
            );

            lista.add(k);
        }
    }

    return lista;
}

public static Korisnik readKorisnikById(int id) throws Exception {
    String sql = "SELECT k.*, u.naziv_uloge FROM korisnik k JOIN uloga u ON k.uloga_id = u.uloga_id WHERE k.korisnik_id = ?";
    Korisnik k = null;

    try (
        Connection conn = DBKonekcija.getKonekcija();
        PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, id);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Uloga uloga = new Uloga(
                    rs.getInt("uloga_id"),
                    rs.getString("naziv_uloge")
                );

                k = new Korisnik(
                    rs.getInt("korisnik_id"),
                    rs.getString("korisnickoIme"),
                    rs.getString("sifra"),
                    rs.getString("ime"),
                    rs.getString("prezime"),
                    rs.getString("email"),
                    uloga
                );
            }
        }
    }

    return k;
}

    public static List<Proizvod> getSviProizvodi() throws SQLException {
        String sql = "SELECT * FROM proizvod";
        List<Proizvod> lista = new ArrayList<>();
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Proizvod p = new Proizvod();
                p.setProizvod_id(rs.getInt("proizvod_id"));
                p.setIme_proizvoda(rs.getString("ime_proizvoda"));
                p.setOpis(rs.getString("opis"));
                p.setCena(rs.getBigDecimal("cena"));
                lista.add(p);
            }
        }
        return lista;
    }

    public static boolean updateCenaProizvoda(int proizvodId, BigDecimal novaCena) throws SQLException {
        String sql = "UPDATE proizvod SET cena = ? WHERE proizvod_id = ?";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBigDecimal(1, novaCena);
            ps.setInt(2, proizvodId);
            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    public static void updateKorisnik(Korisnik k) throws Exception {
        String sql = "UPDATE korisnik SET korisnickoIme=?, sifra=?, ime=?, prezime=?, email=?, uloga_id=? WHERE korisnik_id=?";

        try (
                Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, k.getKorisnicko_ime());
            ps.setString(2, k.getSifra());
            ps.setString(3, k.getIme());
            ps.setString(4, k.getPrezime());
            ps.setString(5, k.getEmail());
            ps.setInt(6, k.getUloga().getUloga_id());
            ps.setInt(7, k.getKorisnik_id());
            ps.executeUpdate();
        }
    }

   

    public static boolean insertKorisnik(Korisnik k) throws SQLException {
        String sql = "INSERT INTO korisnik (korisnickoIme, sifra, ime, prezime, email, uloga_id) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, k.getKorisnicko_ime());
            ps.setString(2, k.getSifra());
            ps.setString(3, k.getIme());
            ps.setString(4, k.getPrezime());
            ps.setString(5, k.getEmail());
            ps.setInt(6, k.getUloga().getUloga_id());
            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    public static List<Paket> getSviPaketi() throws SQLException {
        List<Paket> paketi = new ArrayList<>();
        String sql = "SELECT * FROM paket";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Paket p = new Paket();
                p.setPaket_id(rs.getInt("paket_id"));
                p.setIme_paketa(rs.getString("ime_paketa"));
                p.setOpis_paketa(rs.getString("opis_paketa"));
                p.setIznos(rs.getBigDecimal("iznos"));
                p.setBroj_osoba(rs.getInt("brojOsoba"));
                paketi.add(p);
            }
        }
        return paketi;
    }

    public static boolean sacuvajNarudzbinu(int korisnikId, int proizvodId) throws SQLException {
        String sql = "INSERT INTO narudzbine (korisnik_id, proizvod_id, datum, tip) VALUES (?, ?, NOW(), 'proizvod')";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, korisnikId);
            ps.setInt(2, proizvodId);
            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    public static boolean sacuvajNarudzbinu(Narudzbina n) throws SQLException {
        String sql = "INSERT INTO narudzbine (korisnik_id, proizvod_id, paket_id, tip, datum) VALUES (?, ?, ?, ?, NOW())";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, n.getKorisnik().getKorisnik_id());
            if (n.getProizvod() != null) {
                ps.setInt(2, n.getProizvod().getProizvod_id());
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            if (n.getPaket() != null) {
                ps.setInt(3, n.getPaket().getPaket_id());
            } else {
                ps.setNull(3, Types.INTEGER);
            }
            ps.setString(4, n.getTip());
            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    public static List<Narudzbina> getSveNarudzbine() throws SQLException {
        String sql = "SELECT n.narudzbina_id, n.tip, n.datum, "
                + "k.korisnik_id, k.korisnickoIme, k.ime, k.prezime, k.email, k.uloga_id, "
                + "p.proizvod_id, p.ime_proizvoda, p.opis AS p_opis, p.cena, "
                + "pk.paket_id, pk.ime_paketa, pk.opis_paketa, pk.iznos, pk.brojOsoba, "
                + "u.uloga_id, u.naziv_uloge "
                + "FROM narudzbine n "
                + "JOIN korisnik k ON n.korisnik_id = k.korisnik_id "
                + "JOIN uloga u ON k.uloga_id = u.uloga_id "
                + "LEFT JOIN proizvod p ON n.proizvod_id = p.proizvod_id "
                + "LEFT JOIN paket pk ON n.paket_id = pk.paket_id "
                + "ORDER BY n.datum DESC";
        List<Narudzbina> lista = new ArrayList<>();
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Narudzbina n = new Narudzbina();
                n.setNarudzbina_id(rs.getInt("narudzbina_id"));
                n.setTip(rs.getString("tip"));
                n.setDatum(rs.getTimestamp("datum"));
                Uloga uloga = new Uloga(rs.getInt("uloga_id"), rs.getString("naziv_uloge"));
                Korisnik k = new Korisnik();
                k.setKorisnik_id(rs.getInt("korisnik_id"));
                k.setKorisnicko_ime(rs.getString("korisnickoIme"));
                k.setIme(rs.getString("ime"));
                k.setPrezime(rs.getString("prezime"));
                k.setEmail(rs.getString("email"));
                k.setUloga(uloga);
                n.setKorisnik(k);
                int proizvodId = rs.getInt("proizvod_id");
                if (!rs.wasNull()) {
                    Proizvod p = new Proizvod();
                    p.setProizvod_id(proizvodId);
                    p.setIme_proizvoda(rs.getString("ime_proizvoda"));
                    p.setOpis(rs.getString("p_opis"));
                    p.setCena(rs.getBigDecimal("cena"));
                    n.setProizvod(p);
                }
                int paketId = rs.getInt("paket_id");
                if (!rs.wasNull()) {
                    Paket pk = new Paket();
                    pk.setPaket_id(paketId);
                    pk.setIme_paketa(rs.getString("ime_paketa"));
                    pk.setOpis_paketa(rs.getString("opis_paketa"));
                    pk.setIznos(rs.getBigDecimal("iznos"));
                    pk.setBroj_osoba(rs.getInt("brojOsoba"));
                    n.setPaket(pk);
                }
                lista.add(n);
            }
        }
        return lista;
    }

    public static boolean insertPaket(Paket paket) throws SQLException {
        String sql = "INSERT INTO paket (ime_paketa, opis_paketa, iznos, brojOsoba) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, paket.getIme_paketa());
            ps.setString(2, paket.getOpis_paketa());
            ps.setBigDecimal(3, paket.getIznos());
            ps.setInt(4, paket.getBroj_osoba());
            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    public static boolean deletePaket(int paketId) throws SQLException {
        String sql = "DELETE FROM paket WHERE paket_id = ?";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, paketId);
            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    public static Proizvod getProizvodById(int proizvodId) throws SQLException {
        String sql = "SELECT * FROM proizvod WHERE proizvod_id = ?";
        try (Connection conn = DBKonekcija.getKonekcija();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, proizvodId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Proizvod p = new Proizvod();
                    p.setProizvod_id(rs.getInt("proizvod_id"));
                    p.setIme_proizvoda(rs.getString("ime_proizvoda"));
                    p.setOpis(rs.getString("opis"));
                    p.setCena(rs.getBigDecimal("cena"));
                    return p;
                }
            }
        }
        return null;
    }
}
