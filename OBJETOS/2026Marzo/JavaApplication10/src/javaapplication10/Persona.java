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
public class Persona {
    
    private int DNI;
    private String nombre;
    
    public Persona(int DNI, String nombre){
        this.DNI = DNI;
        this.nombre = nombre;
    }
    
    public int getDNI(){
        return DNI;
    }
}
