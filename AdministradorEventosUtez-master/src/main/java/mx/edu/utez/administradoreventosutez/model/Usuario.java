package mx.edu.utez.administradoreventosutez.model;

public class Usuario {
    private int id;
    private String nombre;
    private String apellidoM;
    private String apellidoP;
    private String correo;
    private String telefono;
    private String contra;
    private String codigo_recuperacion;
    private String rol;

    public Usuario() {
    }


    public Usuario(int id, String nombre, String apellidoM, String apellidoP, String correo, String telefono, String contra, String rol) {
        this.id = id;
        this.nombre = nombre;
        this.apellidoM = apellidoM;
        this.apellidoP = apellidoP;
        this.correo = correo;
        this.telefono = telefono;
        this.contra = contra;
        this.rol = rol;
    }

    public Usuario(int id, String nombre, String apellidoM, String apellidoP, String correo, String telefono, String contra, String codigo_recuperacion, String rol) {
        this.id = id;
        this.nombre = nombre;
        this.apellidoM = apellidoM;
        this.apellidoP = apellidoP;
        this.correo = correo;
        this.telefono = telefono;
        this.contra = contra;
        this.codigo_recuperacion = codigo_recuperacion;
        this.rol = rol;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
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

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String email) {
        this.correo = email;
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
                ',' + correo + ',' + telefono + ',' + contra;
    }

    public String getCodigo_recuperacion() {
        return codigo_recuperacion;
    }

    public void setCodigo_recuperacion(String codigo_recuperacion) {
        this.codigo_recuperacion = codigo_recuperacion;
    }

    public String getRol() {
        return rol;
    }

    public void setRol(String rol) {
        this.rol = rol;
    }
}