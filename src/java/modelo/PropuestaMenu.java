package modelo;

public class PropuestaMenu{
    private int idPropuesta;
    private String fechaPropuesta;
    private boolean yaVotado; // <--- nuevo atributo
    private Menu menuPropuesto; //Composicion

    public PropuestaMenu() {
    }
    
    public PropuestaMenu(int idPropuesta, String fechaPropuesta, Menu menuPropuesto) {
        this.idPropuesta = idPropuesta;
        this.fechaPropuesta = fechaPropuesta;
        this.menuPropuesto = menuPropuesto;
    }

    public int getIdPropuesta() {
        return idPropuesta;
    }

    public void setIdPropuesta(int idPropuesta) {
        this.idPropuesta = idPropuesta;
    }

    public String getFechaPropuesta() {
        return fechaPropuesta;
    }

    public void setFechaPropuesta(String fechaPropuesta) {
        this.fechaPropuesta = fechaPropuesta;
    }

    public boolean isYaVotado() {
        return yaVotado;
    }

    public void setYaVotado(boolean yaVotado) {
        this.yaVotado = yaVotado;
    }

    public Menu getMenuPropuesto() {
        return menuPropuesto;
    }

    public void setMenuPropuesto(Menu menuPropuesto) {
        this.menuPropuesto = menuPropuesto;
    }
    
}
