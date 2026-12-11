package model;

import java.math.BigDecimal;

public class Proizvod {
    private int proizvod_id;
    private String ime_proizvoda;
    private String opis;
    private BigDecimal cena;

    public Proizvod() {
    }

    public Proizvod(int proizvod_id, String ime_proizvoda, String opis, BigDecimal cena) {
        this.proizvod_id = proizvod_id;
        this.ime_proizvoda = ime_proizvoda;
        this.opis = opis;
        this.cena = cena;
    }

    public int getProizvod_id() {
        return proizvod_id;
    }

    public void setProizvod_id(int proizvod_id) {
        this.proizvod_id = proizvod_id;
    }

    public String getIme_proizvoda() {
        return ime_proizvoda;
    }

    public void setIme_proizvoda(String ime_proizvoda) {
        this.ime_proizvoda = ime_proizvoda;
    }

    public String getOpis() {
        return opis;
    }

    public void setOpis(String opis) {
        this.opis = opis;
    }

    public BigDecimal getCena() {
        return cena;
    }

    public void setCena(BigDecimal cena) {
        this.cena = cena;
    }
}