package dao;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import model.Candidato;
import util.ConnectionFactory;

public class CandidatoDAO {

    public void inserir(Candidato candidato) throws SQLException {
        String sql = "INSERT INTO candidato (nome, sexo, data_nasc, cargo_pretendido, texto_curriculo) VALUES (?, ?, ?, ?, ?)";
        Connection conexao = null;
        PreparedStatement stmt = null;

        try {
            conexao = ConnectionFactory.getInstance().getConnection();
            stmt = conexao.prepareStatement(sql);
            stmt.setString(1, candidato.getNome());
            stmt.setString(2, candidato.getSexo());
            stmt.setDate(3, Date.valueOf(candidato.getDataNasc()));
            stmt.setString(4, candidato.getCargoPretendido());
            stmt.setString(5, candidato.getTextoCurriculo());

            stmt.executeUpdate();
        } finally {
            if (stmt != null) stmt.close();
            ConnectionFactory.closeConnection(conexao);
        }
    }

    public List<Candidato> listarTodos() throws SQLException {
        String sql = "SELECT * FROM candidato ORDER BY nome";
        Connection conexao = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Candidato> candidatos = new ArrayList<>();

        try {
            conexao = ConnectionFactory.getInstance().getConnection();
            stmt = conexao.prepareStatement(sql);
            rs = stmt.executeQuery();

            while (rs.next()) {
                Candidato candidato = new Candidato();
                candidato.setCodigo(rs.getInt("codigo"));
                candidato.setNome(rs.getString("nome"));
                candidato.setSexo(rs.getString("sexo"));
                candidato.setDataNasc(rs.getDate("data_nasc").toLocalDate());
                candidato.setCargoPretendido(rs.getString("cargo_pretendido"));
                candidato.setTextoCurriculo(rs.getString("texto_curriculo"));

                candidatos.add(candidato);
            }
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            ConnectionFactory.closeConnection(conexao);
        }

        return candidatos;
    }

    public Candidato buscarPorCodigo(int codigo) throws SQLException {
        String sql = "SELECT * FROM candidato WHERE codigo = ?";
        Connection conexao = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conexao = ConnectionFactory.getInstance().getConnection();
            stmt = conexao.prepareStatement(sql);
            stmt.setInt(1, codigo);
            rs = stmt.executeQuery();

            if (rs.next()) {
                Candidato candidato = new Candidato();
                candidato.setCodigo(rs.getInt("codigo"));
                candidato.setNome(rs.getString("nome"));
                candidato.setSexo(rs.getString("sexo"));
                candidato.setDataNasc(rs.getDate("data_nasc").toLocalDate());
                candidato.setCargoPretendido(rs.getString("cargo_pretendido"));
                candidato.setTextoCurriculo(rs.getString("texto_curriculo"));

                return candidato;
            }
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            ConnectionFactory.closeConnection(conexao);
        }

        return null;
    }

    public void atualizar(Candidato candidato) throws SQLException {
        String sql = "UPDATE candidato SET nome = ?, sexo = ?, data_nasc = ?, cargo_pretendido = ?, texto_curriculo = ? WHERE codigo = ?";
        Connection conexao = null;
        PreparedStatement stmt = null;

        try {
            conexao = ConnectionFactory.getInstance().getConnection();
            stmt = conexao.prepareStatement(sql);
            stmt.setString(1, candidato.getNome());
            stmt.setString(2, candidato.getSexo());
            stmt.setDate(3, Date.valueOf(candidato.getDataNasc()));
            stmt.setString(4, candidato.getCargoPretendido());
            stmt.setString(5, candidato.getTextoCurriculo());
            stmt.setInt(6, candidato.getCodigo());

            stmt.executeUpdate();
        } finally {
            if (stmt != null) stmt.close();
            ConnectionFactory.closeConnection(conexao);
        }
    }

    public void excluir(int codigo) throws SQLException {
        String sql = "DELETE FROM candidato WHERE codigo = ?";
        Connection conexao = null;
        PreparedStatement stmt = null;

        try {
            conexao = ConnectionFactory.getInstance().getConnection();
            stmt = conexao.prepareStatement(sql);
            stmt.setInt(1, codigo);

            stmt.executeUpdate();
        } finally {
            if (stmt != null) stmt.close();
            ConnectionFactory.closeConnection(conexao);
        }
    }
}