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
public class Empresa {
    
    private String nombre;
    private String direccion;
    private Oficina[][] oficinas;
    
    public Empresa(String nombre, String direccion){
        this.nombre = nombre;
        this.direccion = direccion;
        oficinas = new Oficina[2][9];
        
        for (int i = 0; i < 2; i++){
            for (int j = 0; j < 9; j++){
                oficinas[i][j] = new Oficina();
            }
        }
    }
    
    public void alquilarOficina(Persona persona, float monto, 
                                int piso, int oficina){
        oficinas[piso-1][oficina-1].setDueño(persona);
        oficinas[piso-1][oficina-1].setMonto(monto);
    }
    
    public void liberarOficina(int DNI, boolean seAmuebla){
        boolean aux = true;
        int i = 0;
        int j = 0;
        while (i < 2 && aux) {
             while (j < 9 && aux){
                if (oficinas[i][j].getDueño().getDNI() == DNI){
                     aux = false;
                     oficinas[i][j].amueblar(seAmuebla);
                     oficinas[i][j].setDueño(null);     
                }
                j++;
            }
            i++;
        }
    }
    
    public void aumentarMontos(){
        for (int i = 0; i < 9; i++){
            for (int j = 0; j < 2; j++){
                double precio = oficinas[i][j].getPrecio()*(1 + (j * 0.05));
                oficinas[i][j].setMonto(precio);
            }
        }
    }
    
    public int oficinasAlquiladas(int piso){
        int cont = 0;
        for (int i = 0; i < 10; i++){
            if (oficinas[i][piso].getDueño() != null) {
                if (oficinas[i][piso].isAmueblada()){
                    cont++;
                }
            }
        }
        return cont;
    }
}
