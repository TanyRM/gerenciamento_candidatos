<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Lista de Candidatos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h2 class="mb-0">Lista de Candidatos</h2>
            <a href="${pageContext.request.contextPath}/candidato?action=novo" class="btn btn-primary">
                Cadastrar Novo Candidato
            </a>
        </div>
        <div class="card-body">
            <c:if test="${empty candidatos}">
                <div class="alert alert-info" role="alert">
                    Nenhum candidato cadastrado.
                </div>
            </c:if>

            <c:if test="${not empty candidatos}">
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                        <tr>
                            <th>Nome</th>
                            <th>Sexo</th>
                            <th>Data de Nascimento</th>
                            <th>Cargo Pretendido</th>
                            <th width="200">Ações</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="candidato" items="${candidatos}">
                            <tr>
                                <td>${candidato.nome}</td>
                                <td>
                                    <c:if test="${candidato.sexo == 'M'}">Masculino</c:if>
                                    <c:if test="${candidato.sexo == 'F'}">Feminino</c:if>
                                </td>
                                <td>${candidato.dataNasc}</td>
                                <td>${candidato.cargoPretendido}</td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <a href="${pageContext.request.contextPath}/candidato?action=visualizar&codigo=${candidato.codigo}"
                                           class="btn btn-info btn-sm">Visualizar</a>
                                        <a href="${pageContext.request.contextPath}/candidato?action=editar&codigo=${candidato.codigo}"
                                           class="btn btn-warning btn-sm">Editar</a>
                                        <a href="${pageContext.request.contextPath}/candidato?action=excluir&codigo=${candidato.codigo}"
                                           class="btn btn-danger btn-sm"
                                           onclick="return confirm('Tem certeza que deseja excluir este candidato?')">Excluir</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>

            <div class="mt-3">
                <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">Voltar</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>