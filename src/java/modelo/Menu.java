package modelo;

public class Menu {
    private int idMenu;
    private String tipo;
    private String fecha;
    private String platoPrincipal;
    private String guarnicion;
    private String entrada;
    private String acompañamiento;
    private String bebida;
    private String postre;
    private int likes;
    private int dislikes;
    private String votoUsuario;
    private String plantel;

    public Menu() {
    }

    public Menu(int idMenu, String tipo, String fecha, String platoPrincipal, String guarnicion, String entrada, String acompañamiento, String bebida, String postre, int likes, int dislikes, String votoUsuario, String plantel) {
        this.idMenu = idMenu;
        this.tipo = tipo;
        this.fecha = fecha;
        this.platoPrincipal = platoPrincipal;
        this.guarnicion = guarnicion;
        this.entrada = entrada;
        this.acompañamiento = acompañamiento;
        this.bebida = bebida;
        this.postre = postre;
        this.likes = likes;
        this.dislikes = dislikes;
        this.votoUsuario = votoUsuario;
        this.plantel = plantel;
    }

    public int getIdMenu() {
        return idMenu;
    }

    public void setIdMenu(int idMenu) {
        this.idMenu = idMenu;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getFecha() {
        return fecha;
    }

    public void setFecha(String fecha) {
        this.fecha = fecha;
    }

    public String getPlatoPrincipal() {
        return platoPrincipal;
    }

    public void setPlatoPrincipal(String platoPrincipal) {
        this.platoPrincipal = platoPrincipal;
    }

    public String getGuarnicion() {
        return guarnicion;
    }

    public void setGuarnicion(String guarnicion) {
        this.guarnicion = guarnicion;
    }

    public String getEntrada() {
        return entrada;
    }

    public void setEntrada(String entrada) {
        this.entrada = entrada;
    }

    public String getAcompañamiento() {
        return acompañamiento;
    }

    public void setAcompañamiento(String acompañamiento) {
        this.acompañamiento = acompañamiento;
    }

    public String getBebida() {
        return bebida;
    }

    public void setBebida(String bebida) {
        this.bebida = bebida;
    }

    public String getPostre() {
        return postre;
    }

    public void setPostre(String postre) {
        this.postre = postre;
    }

    public int getLikes() {
        return likes;
    }

    public void setLikes(int likes) {
        this.likes = likes;
    }

    public int getDislikes() {
        return dislikes;
    }

    public void setDislikes(int dislikes) {
        this.dislikes = dislikes;
    }

    public String getVotoUsuario() {
        return votoUsuario;
    }

    public void setVotoUsuario(String votoUsuario) {
        this.votoUsuario = votoUsuario;
    }

    public String getPlantel() {
        return plantel;
    }

    public void setPlantel(String plantel) {
        this.plantel = plantel;
    }
    
}
