<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Visualizar Candidato</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header">
                    <h2 class="mb-0">Detalhes do Candidato</h2>
                </div>
                <div class="card-body">
                    <c:if test="${not empty candidato}">
                        <div class="row mb-3">
                            <div class="col-sm-3"><strong>Código:</strong></div>
                            <div class="col-sm-9">${candidato.codigo}</div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-sm-3"><strong>Nome:</strong></div>
                            <div class="col-sm-9">${candidato.nome}</div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-sm-3"><strong>Sexo:</strong></div>
                            <div class="col-sm-9">
                                <c:if test="${candidato.sexo == 'M'}">Masculino</c:if>
                                <c:if test="${candidato.sexo == 'F'}">Feminino</c:if>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-sm-3"><strong>Data de Nascimento:</strong></div>
                            <div class="col-sm-9">${candidato.dataNasc}</div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-sm-3"><strong>Cargo Pretendido:</strong></div>
                            <div class="col-sm-9">
                                <c:choose>
                                    <c:when test="${empty candidato.cargoPretendido}">
                                        <em class="text-muted">Não informado</em>
                                    </c:when>
                                    <c:otherwise>
                                        ${candidato.cargoPretendido}
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-sm-3"><strong>Currículo:</strong></div>
                            <div class="col-sm-9">
                                <div class="border p-3 bg-light">
                                    <c:choose>
                                        <c:when test="${empty candidato.textoCurriculo}">
                                            <em class="text-muted">Não informado</em>
                                        </c:when>
                                        <c:otherwise>
                                            ${candidato.textoCurriculo}
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:if>

                    <c:if test="${empty candidato}">
                        <div class="alert alert-warning" role="alert">
                            Candidato não encontrado.
                        </div>
                    </c:if>

                    <div class="d-flex justify-content-between">
                        <a href="${pageContext.request.contextPath}/candidato?action=listar" class="btn btn-secondary">Voltar</a>
                        <c:if test="${not empty candidato}">
                            <a href="${pageContext.request.contextPath}/candidato?action=editar&codigo=${candidato.codigo}" class="btn btn-warning">Editar</a>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>