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
public class Uloga {
    private int uloga_id;
    private String naziv_uloge;

    public Uloga() {
    }

    public Uloga(int uloga_id, String naziv_uloge) {
        this.uloga_id = uloga_id;
        this.naziv_uloge = naziv_uloge;
    }
    

    public int getUloga_id() {
        return uloga_id;
    }

    public void setUloga_id(int uloga_id) {
        this.uloga_id = uloga_id;
    }

    public String getNaziv_uloge() {
        return naziv_uloge;
    }

    public void setNaziv_uloge(String naziv_uloge) {
        this.naziv_uloge = naziv_uloge;
    }

   
}
