<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cadastrar Novo Candidato</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header">
                    <h2 class="mb-0">Cadastrar Novo Candidato</h2>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/candidato" method="post" novalidate>
                        <input type="hidden" name="action" value="inserir">

                        <div class="mb-3">
                            <label for="nome" class="form-label">Nome *</label>
                            <input type="text" class="form-control" id="nome" name="nome" required maxlength="60">
                            <div class="invalid-feedback">
                                Informe o nome.
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Sexo *</label>
                            <div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="sexo" id="masculino" value="M" required>
                                    <label class="form-check-label" for="masculino">Masculino</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="sexo" id="feminino" value="F" required>
                                    <label class="form-check-label" for="feminino">Feminino</label>
                                </div>
                                <div class="invalid-feedback">
                                    Selecione o sexo.
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="dataNasc" class="form-label">Data de Nascimento *</label>
                            <input type="date" class="form-control" id="dataNasc" name="dataNasc" required>
                            <div class="invalid-feedback">
                                Informe a data de nascimento.
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="cargoPretendido" class="form-label">Cargo Pretendido</label>
                            <input type="text" class="form-control" id="cargoPretendido" name="cargoPretendido" maxlength="25">
                        </div>

                        <div class="mb-3">
                            <label for="textoCurriculo" class="form-label">Texto do Currículo</label>
                            <textarea class="form-control" id="textoCurriculo" name="textoCurriculo" rows="5" maxlength="800"></textarea>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">Voltar</a>
                            <button type="submit" class="btn btn-primary">Cadastrar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (function() {
        'use strict';
        window.addEventListener('load', function() {
            var forms = document.getElementsByTagName('form');
            var validation = Array.prototype.filter.call(forms, function(form) {
                form.addEventListener('submit', function(event) {
                    if (form.checkValidity() === false) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
            });
        }, false);
    })();
</script>
</body>
</html>