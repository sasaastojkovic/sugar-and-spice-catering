/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package model;

import java.sql.Timestamp;

public class Narudzbina {
    private int narudzbina_id;
    private Korisnik korisnik;
    private Proizvod proizvod;
    private Paket paket;
    private Timestamp datum;
    private String tip;

    public Narudzbina() {
    }

    public Narudzbina(int narudzbina_id, Korisnik korisnik, Proizvod proizvod, Paket paket, Timestamp datum, String tip) {
        this.narudzbina_id = narudzbina_id;
        this.korisnik = korisnik;
        this.proizvod = proizvod;
        this.paket = paket;
        this.datum = datum;
        this.tip = tip;
    }

    public int getNarudzbina_id() {
        return narudzbina_id;
    }

    public void setNarudzbina_id(int narudzbina_id) {
        this.narudzbina_id = narudzbina_id;
    }

    public Korisnik getKorisnik() {
        return korisnik;
    }

    public void setKorisnik(Korisnik korisnik) {
        this.korisnik = korisnik;
    }

    public Proizvod getProizvod() {
        return proizvod;
    }

    public void setProizvod(Proizvod proizvod) {
        this.proizvod = proizvod;
    }

    public Paket getPaket() {
        return paket;
    }

    public void setPaket(Paket paket) {
        this.paket = paket;
    }

    public Timestamp getDatum() {
        return datum;
    }

    public void setDatum(Timestamp datum) {
        this.datum = datum;
    }

    public String getTip() {
        return tip;
    }

    public void setTip(String tip) {
        this.tip = tip;
    }
}