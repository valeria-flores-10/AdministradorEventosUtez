package mx.edu.utez.administradoreventosutez.model;

public class Usuario {
    private int id;
    private String nombre;
    private String apellidoM;
    private String apellidoP;
    private String email;
    private String telefono;
    private String contra;
    private String codigo_recupera;

    public Usuario() {
    }


    public Usuario(int id, String nombre, String apellidoM, String apellidoP, String email, String telefono, String contra) {
        this.id = id;
        this.nombre = nombre;
        this.apellidoM = apellidoM;
        this.apellidoP = apellidoP;
        this.email = email;
        this.telefono = telefono;
        this.contra = contra;
    }

    public Usuario(int id, String nombre, String apellidoM, String apellidoP, String email, String telefono, String contra, String codigo_recupera) {
        this.id = id;
        this.nombre = nombre;
        this.apellidoM = apellidoM;
        this.apellidoP = apellidoP;
        this.email = email;
        this.telefono = telefono;
        this.contra = contra;
        this.codigo_recupera = codigo_recupera;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellidoM() {
        return apellidoM;
    }

    public void setApellidoM(String apellido) {
        this.apellidoM = apellido;
    }

    public String getApellidoP() {
        return apellidoP;
    }

    public void setApellidoP(String apellidoP) {
        this.apellidoP = apellidoP;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getContra() {
        return contra;
    }

    public void setContra(String contra) {
        this.contra = contra;
    }

    @Override
    public String toString() {
        return nombre + ',' + apellidoM + ',' + apellidoP +  ',' +
                ',' + email + ',' + telefono + ',' + contra;
    }

    public String getCodigo_recuperacion() {
        return codigo_recupera;
    }

    public void setCodigo_recuperacion(String codigo_recuperacion) {
        this.codigo_recupera = codigo_recuperacion;
    }
}
