/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package model;

/**
 *
 * @author Sasa
 */
public class Korisnik {
    private int korisnik_id;
    private String korisnicko_ime;
    private String sifra;
    private String ime;
    private String prezime;
    private String email;
    private Uloga uloga;

    public Korisnik() {
    }

    public Korisnik(int korisnik_id, String korisnicko_ime, String sifra, String ime, String prezime, String email, Uloga uloga) {
        this.korisnik_id = korisnik_id;
        this.korisnicko_ime = korisnicko_ime;
        this.sifra = sifra;
        this.ime = ime;
        this.prezime = prezime;
        this.email = email;
        this.uloga = uloga;
    }

    

    
    public int getKorisnik_id() { return korisnik_id; }
    public void setKorisnik_id(int korisnik_id) { this.korisnik_id = korisnik_id; }

    public String getKorisnicko_ime() { return korisnicko_ime; }
    public void setKorisnicko_ime(String korisnicko_ime) { this.korisnicko_ime = korisnicko_ime; }

    public String getSifra() { return sifra; }
    public void setSifra(String sifra) { this.sifra = sifra; }

    public String getIme() { return ime; }
    public void setIme(String ime) { this.ime = ime; }

    public String getPrezime() { return prezime; }
    public void setPrezime(String prezime) { this.prezime = prezime; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public Uloga getUloga() { return uloga; }
    public void setUloga(Uloga uloga) { this.uloga = uloga; }
}
