// CLASE ENCAPSULADA
package alumno;

public class Alumno {
    private int id_alumno;
    private int id_ciclo;
    private String curp;
    private String nombre;
    private String apellido_paterno;
    private String apellido_materno;
    private String fecha_nacimiento;
    private String genero;
    private String domicilio;
    private int matricula;
    private String correo_institucional;
    
    private final String institucion = "sep.gob";

    public Alumno(String curp, String nombre, String apellido_paterno, String apellido_materno, 
            String fecha_nacimiento, String genero, String domicilio, int matricula, 
            String correo_institucional) {
        this.curp = curp;
        this.nombre = nombre;
        this.apellido_paterno = apellido_paterno;
        this.apellido_materno = apellido_materno;
        this.fecha_nacimiento = fecha_nacimiento;
        this.genero = genero;
        this.domicilio = domicilio;
        this.matricula = matricula;
        this.correo_institucional = correo_institucional;
    }

    public int getId_alumno() {
        return id_alumno;
    }

    public void setId_alumno(int id_alumno) {
        this.id_alumno = id_alumno;
    }

    public int getId_ciclo() {
        return id_ciclo;
    }

    public void setId_ciclo(int id_ciclo) {
        this.id_ciclo = id_ciclo;
    }

    public String getCurp() {
        return curp;
    }

    public void setCurp(String curp) {
        this.curp = curp;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellido_paterno() {
        return apellido_paterno;
    }

    public void setApellido_paterno(String apellido_paterno) {
        this.apellido_paterno = apellido_paterno;
    }

    public String getApellido_materno() {
        return apellido_materno;
    }

    public void setApellido_materno(String apellido_materno) {
        this.apellido_materno = apellido_materno;
    }

    public String getFecha_nacimiento() {
        return fecha_nacimiento;
    }

    public void setFecha_nacimiento(String fecha_nacimiento) {
        this.fecha_nacimiento = fecha_nacimiento;
    }

    public String getGenero() {
        return genero;
    }

    public void setGenero(String genero) {
        this.genero = genero;
    }

    public String getDomicilio() {
        return domicilio;
    }

    public void setDomicilio(String domicilio) {
        this.domicilio = domicilio;
    }

    public int getMatricula() {
        return matricula;
    }

    public void setMatricula(int matricula) {
        this.matricula = matricula;
    }

    public String getCorreo_institucional() {
        return correo_institucional;
    }

    public void setCorreo_institucional(String correo_institucional) {
        this.correo_institucional = generateCorreo_institucional();
    }
    
    public String generateCorreo_institucional(){
        String temp = apellido_paterno.toLowerCase().trim() + (apellido_materno.toLowerCase()).trim().charAt(0) + "_" + nombre.toLowerCase().trim().split(" ")[0];
        return temp + "@" + institucion + ".mx";
    }
    
    
    
    
}
