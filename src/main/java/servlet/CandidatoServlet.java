package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.CandidatoDAO;
import model.Candidato;

@WebServlet("/candidato")
public class CandidatoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private CandidatoDAO candidatoDAO;

    @Override
    public void init() {
        candidatoDAO = new CandidatoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            switch (action) {
                case "novo":
                    mostrarFormularioNovo(request, response);
                    break;
                case "listar":
                    listarCandidatos(request, response);
                    break;
                case "visualizar":
                    visualizarCandidato(request, response);
                    break;
                case "editar":
                    mostrarFormularioEdicao(request, response);
                    break;
                case "excluir":
                    excluirCandidato(request, response);
                    break;
                default:
                    listarCandidatos(request, response);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("inserir".equals(action)) {
                inserirCandidato(request, response);
            } else if ("atualizar".equals(action)) {
                atualizarCandidato(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void mostrarFormularioNovo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/novoCandidato.jsp").forward(request, response);
    }

    private void listarCandidatos(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Candidato> candidatos = candidatoDAO.listarTodos();
        request.setAttribute("candidatos", candidatos);
        request.getRequestDispatcher("/listarCandidatos.jsp").forward(request, response);
    }

    private void visualizarCandidato(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int codigo = Integer.parseInt(request.getParameter("codigo"));
        Candidato candidato = candidatoDAO.buscarPorCodigo(codigo);
        request.setAttribute("candidato", candidato);
        request.getRequestDispatcher("/visualizarCandidato.jsp").forward(request, response);
    }

    private void mostrarFormularioEdicao(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int codigo = Integer.parseInt(request.getParameter("codigo"));
        Candidato candidato = candidatoDAO.buscarPorCodigo(codigo);
        request.setAttribute("candidato", candidato);
        request.getRequestDispatcher("/editarCandidato.jsp").forward(request, response);
    }

    private void inserirCandidato(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        String nome = request.getParameter("nome");
        String sexo = request.getParameter("sexo");
        LocalDate dataNasc = LocalDate.parse(request.getParameter("dataNasc"));
        String cargoPretendido = request.getParameter("cargoPretendido");
        String textoCurriculo = request.getParameter("textoCurriculo");

        Candidato candidato = new Candidato(nome, sexo, dataNasc, cargoPretendido, textoCurriculo);
        candidatoDAO.inserir(candidato);

        response.sendRedirect(request.getContextPath() + "/candidato?action=listar");
    }

    private void atualizarCandidato(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int codigo = Integer.parseInt(request.getParameter("codigo"));
        String nome = request.getParameter("nome");
        String sexo = request.getParameter("sexo");
        LocalDate dataNasc = LocalDate.parse(request.getParameter("dataNasc"));
        String cargoPretendido = request.getParameter("cargoPretendido");
        String textoCurriculo = request.getParameter("textoCurriculo");

        Candidato candidato = new Candidato(codigo, nome, sexo, dataNasc, cargoPretendido, textoCurriculo);
        candidatoDAO.atualizar(candidato);

        response.sendRedirect(request.getContextPath() + "/candidato?action=listar");
    }

    private void excluirCandidato(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int codigo = Integer.parseInt(request.getParameter("codigo"));
        candidatoDAO.excluir(codigo);

        response.sendRedirect(request.getContextPath() + "/candidato?action=listar");
    }
}