<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sistema de Candidatos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header text-center">
                    <h1 class="mb-0">Sistema de Gerenciamento de Candidatos</h1>
                </div>
                <div class="card-body text-center">

                    <div class="d-grid gap-3">
                        <a href="${pageContext.request.contextPath}/candidato?action=novo" class="btn btn-primary btn-lg">
                            <i class="bi bi-person-plus"></i> Cadastrar Novo Candidato
                        </a>
                        <a href="${pageContext.request.contextPath}/candidato?action=listar" class="btn btn-info btn-lg">
                            <i class="bi bi-list"></i> Listar Candidatos
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>