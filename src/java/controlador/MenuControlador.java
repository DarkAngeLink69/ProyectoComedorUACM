package controlador;

import modelo.Menu;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/MenuControlador")
public class MenuControlador extends HttpServlet {

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    String accion = request.getParameter("accion");
    String origen = request.getParameter("origen");
    String redirectPage = "MenuDelDia.jsp";
    if ("MenuSemanal".equalsIgnoreCase(origen)) {
        redirectPage = "MenuSemanal.jsp";
    }

    MenuDAO dao = new MenuDAO();

    try {
        if ("agregar".equalsIgnoreCase(accion)) {
            Menu m = new Menu();
            m.setFecha(request.getParameter("fecha"));
            m.setTipo(request.getParameter("tipo"));
            m.setPlatoPrincipal(request.getParameter("plato_principal"));
            m.setGuarnicion(request.getParameter("guarnicion"));
            m.setEntrada(request.getParameter("entrada"));
            m.setAcompañamiento(request.getParameter("acompañamiento"));
            m.setBebida(request.getParameter("bebida"));
            m.setPostre(request.getParameter("postre"));
            m.setPlantel(request.getParameter("plantel"));
            
            dao.crear(m);
            response.sendRedirect(redirectPage + "?msg=agregado");

        } else if ("editar".equalsIgnoreCase(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Menu m = new Menu();
            m.setIdMenu(id);
            m.setFecha(request.getParameter("fecha"));
            m.setTipo(request.getParameter("tipo"));
            m.setPlatoPrincipal(request.getParameter("plato_principal"));
            m.setGuarnicion(request.getParameter("guarnicion"));
            m.setEntrada(request.getParameter("entrada"));
            m.setAcompañamiento(request.getParameter("acompañamiento"));
            m.setBebida(request.getParameter("bebida"));
            m.setPostre(request.getParameter("postre"));
            m.setPlantel(request.getParameter("plantel"));

            dao.actualizar(m);
            response.sendRedirect(redirectPage + "?msg=editado");

        } else if ("eliminar".equalsIgnoreCase(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.eliminar(id);
            response.sendRedirect(redirectPage + "?msg=eliminado");

        } 
        // NUEVO BLOQUE PARA VOTOS
        else if ("like".equalsIgnoreCase(accion) || "dislike".equalsIgnoreCase(accion)) {
            int idMenu = Integer.parseInt(request.getParameter("id"));
            int idUsuario = (Integer) request.getSession().getAttribute("idUsuario");
            dao.registrarVoto(idMenu, idUsuario, accion);
            response.sendRedirect(redirectPage);

        } else {
            response.sendRedirect(redirectPage + "?error=Acción no reconocida");
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect(redirectPage + "?error=" + e.getMessage());
    }
}
}
