<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.io.*,java.util.*,java.text.*" %>
<%
    String msgStatus = "";
    String tipoAlerta = "";

    if ("POST".equals(request.getMethod())) {
        request.setCharacterEncoding("UTF-8");

        String nome     = request.getParameter("nome");
        String email    = request.getParameter("email");
        String telefone = request.getParameter("telefone");
        String mensagem = request.getParameter("mensagem");

        // Validação
        if (nome == null || nome.trim().isEmpty()) {
            msgStatus  = "Por favor, informe seu nome completo.";
            tipoAlerta = "error";
        } else if (email == null || email.trim().isEmpty()) {
            msgStatus  = "Por favor, informe seu e-mail.";
            tipoAlerta = "error";
        } else {
            // Cria a pasta /dados se não existir
            String pasta = application.getRealPath("/dados");
            new File(pasta).mkdirs();

            // Monta a linha de registro (campos separados por |)
            String data  = new SimpleDateFormat("dd/MM/yyyy HH:mm").format(new Date());
            String linha = nome.trim()
                + "|" + email.trim()
                + "|" + (telefone != null ? telefone.trim() : "")
                + "|" + (mensagem != null ? mensagem.trim().replace("|", " ").replace("\n", " ") : "")
                + "|" + data + "\n";

            // Salva no arquivo (append = true para não sobrescrever)
            String arquivo = pasta + File.separator + "voluntarios.txt";
            OutputStreamWriter osw = new OutputStreamWriter(new FileOutputStream(arquivo, true), "UTF-8");
            osw.write(linha);
            osw.close();

            msgStatus  = "Cadastro realizado com sucesso! Entraremos em contato em breve.";
            tipoAlerta = "success";
        }
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Seja Voluntário - Instituto Ação Cidadã</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="accessibility.css">
</head>
<body>

    <header>
        <a href="index.html" class="logo">Instituto <span>Ação Cidadã</span></a>
        <nav>
            <a href="index.html">Início</a>
            <a href="sobre.html">Sobre</a>
            <a href="voluntarios.jsp">Voluntários</a>
            <a href="contato.jsp">Contato</a>
            <a href="admin.jsp">Admin</a>
        </nav>
    </header>

    <div class="hero" style="padding: 3.5rem 2rem;">
        <h1 style="font-size: 2rem;">Seja Voluntário</h1>
        <p>Preencha o formulário abaixo e faça parte da nossa rede de voluntários</p>
    </div>

    <section>
        <div class="form-container">

            <% if (!msgStatus.isEmpty()) { %>
                <div class="alert alert-<%= tipoAlerta %>">
                    <%= msgStatus %>
                </div>
            <% } %>

            <h2 style="color: #1a6e35; margin-bottom: 1.5rem; font-size: 1.4rem;">
                Cadastro de Voluntário
            </h2>

            <form method="POST" action="voluntarios.jsp">

                <div class="form-group">
                    <label for="nome">Nome Completo *</label>
                    <input type="text" id="nome" name="nome" placeholder="Seu nome completo" maxlength="100">
                </div>

                <div class="form-group">
                    <label for="email">E-mail *</label>
                    <input type="email" id="email" name="email" placeholder="seu@email.com" maxlength="150">
                </div>

                <div class="form-group">
                    <label for="telefone">Telefone</label>
                    <input type="tel" id="telefone" name="telefone" placeholder="(11) 99999-9999" maxlength="20">
                </div>

                <div class="form-group">
                    <label for="mensagem">Por que deseja ser voluntário?</label>
                    <textarea id="mensagem" name="mensagem" placeholder="Conte um pouco sobre sua motivação e disponibilidade..."></textarea>
                </div>

                <button type="submit" class="btn-submit">Enviar Cadastro</button>

            </form>
        </div>
    </section>

    <footer>
        <p><strong>Instituto Ação Cidadã</strong></p>
        <p>Educação · Inclusão · Diversidade</p>
        <p>© 2025 Instituto Ação Cidadã · Todos os direitos reservados</p>
    </footer>

</body>
</html>
