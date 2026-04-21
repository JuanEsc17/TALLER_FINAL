/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package javaapplication10;

/**
 *
 * @author Juan Escudero
 */
public class Oficina {
    
    private boolean amueblada;
    private Persona dueño;
    private double precio;
    
    public Oficina(){
        amueblada = false;
    }
    public void setDueño(Persona persona){
        this.dueño = persona;
    }
    
    public void setMonto(double monto){
        this.precio = monto;
    }
    
    public Persona getDueño(){
        return dueño;
    }
    
    public void amueblar(boolean amueblar){
        if (!amueblada) {
            this.toggleAmueblada();
        }
    }
    
    public void toggleAmueblada(){
        amueblada = !amueblada;
    }
    
    public double getPrecio(){
        return this.precio;
    }
    
    public boolean isAmueblada(){
        return amueblada;
    }
   
}
