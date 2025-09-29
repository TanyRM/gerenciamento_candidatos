package model;

import java.time.LocalDate;

public class Candidato {
    private int codigo;
    private String nome;
    private String sexo;
    private LocalDate dataNasc;
    private String cargoPretendido;
    private String textoCurriculo;

    public Candidato() {}

    public Candidato(String nome, String sexo, LocalDate dataNasc, String cargoPretendido, String textoCurriculo) {
        this.nome = nome;
        this.sexo = sexo;
        this.dataNasc = dataNasc;
        this.cargoPretendido = cargoPretendido;
        this.textoCurriculo = textoCurriculo;
    }

    public Candidato(int codigo, String nome, String sexo, LocalDate dataNasc, String cargoPretendido, String textoCurriculo) {
        this.codigo = codigo;
        this.nome = nome;
        this.sexo = sexo;
        this.dataNasc = dataNasc;
        this.cargoPretendido = cargoPretendido;
        this.textoCurriculo = textoCurriculo;
    }

    // Getters e Setters
    public int getCodigo() {
        return codigo;
    }

    public void setCodigo(int codigo) {
        this.codigo = codigo;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getSexo() {
        return sexo;
    }

    public void setSexo(String sexo) {
        this.sexo = sexo;
    }

    public LocalDate getDataNasc() {
        return dataNasc;
    }

    public void setDataNasc(LocalDate dataNasc) {
        this.dataNasc = dataNasc;
    }

    public String getCargoPretendido() {
        return cargoPretendido;
    }

    public void setCargoPretendido(String cargoPretendido) {
        this.cargoPretendido = cargoPretendido;
    }

    public String getTextoCurriculo() {
        return textoCurriculo;
    }

    public void setTextoCurriculo(String textoCurriculo) {
        this.textoCurriculo = textoCurriculo;
    }
}