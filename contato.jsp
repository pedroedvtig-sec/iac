<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.io.*,java.util.*,java.text.*" %>
<%
    String msgStatus = "";
    String tipoAlerta = "";

    if ("POST".equals(request.getMethod())) {
        request.setCharacterEncoding("UTF-8");

        String nome     = request.getParameter("nome");
        String email    = request.getParameter("email");
        String assunto  = request.getParameter("assunto");
        String mensagem = request.getParameter("mensagem");

        // Validação
        if (nome == null || nome.trim().isEmpty()) {
            msgStatus  = "Por favor, informe seu nome completo.";
            tipoAlerta = "error";
        } else if (email == null || email.trim().isEmpty()) {
            msgStatus  = "Por favor, informe seu e-mail.";
            tipoAlerta = "error";
        } else if (mensagem == null || mensagem.trim().isEmpty()) {
            msgStatus  = "Por favor, escreva sua mensagem.";
            tipoAlerta = "error";
        } else {
            // Cria a pasta /dados se não existir
            String pasta = application.getRealPath("/dados");
            new File(pasta).mkdirs();

            // Monta a linha de registro
            String data  = new SimpleDateFormat("dd/MM/yyyy HH:mm").format(new Date());
            String linha = nome.trim()
                + "|" + email.trim()
                + "|" + (assunto != null ? assunto.trim().replace("|", " ") : "")
                + "|" + mensagem.trim().replace("|", " ").replace("\n", " ")
                + "|" + data + "\n";

            // Salva no arquivo
            String arquivo = pasta + File.separator + "contatos.txt";
            OutputStreamWriter osw = new OutputStreamWriter(new FileOutputStream(arquivo, true), "UTF-8");
            osw.write(linha);
            osw.close();

            msgStatus  = "Mensagem enviada com sucesso! Responderemos em breve.";
            tipoAlerta = "success";
        }
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contato - Instituto Ação Cidadã</title>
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
        <h1 style="font-size: 2rem;">Entre em Contato</h1>
        <p>Tem alguma dúvida ou quer saber mais sobre o Instituto? Fale conosco!</p>
    </div>

    <section>
        <div class="contact-grid">

            <div>
                <div class="form-container" style="margin: 0;">

                    <% if (!msgStatus.isEmpty()) { %>
                        <div class="alert alert-<%= tipoAlerta %>">
                            <%= msgStatus %>
                        </div>
                    <% } %>

                    <h2 style="color: #1a6e35; margin-bottom: 1.5rem; font-size: 1.4rem;">
                        Envie uma Mensagem
                    </h2>

                    <form method="POST" action="contato.jsp">

                        <div class="form-group">
                            <label for="nome">Nome Completo *</label>
                            <input type="text" id="nome" name="nome" placeholder="Seu nome completo" maxlength="100">
                        </div>

                        <div class="form-group">
                            <label for="email">E-mail *</label>
                            <input type="email" id="email" name="email" placeholder="seu@email.com" maxlength="150">
                        </div>

                        <div class="form-group">
                            <label for="assunto">Assunto</label>
                            <input type="text" id="assunto" name="assunto" placeholder="Sobre o que você quer falar?" maxlength="200">
                        </div>

                        <div class="form-group">
                            <label for="mensagem">Mensagem *</label>
                            <textarea id="mensagem" name="mensagem" placeholder="Escreva sua mensagem aqui..."></textarea>
                        </div>

                        <button type="submit" class="btn-submit">Enviar Mensagem</button>

                    </form>
                </div>
            </div>

            <div class="contact-info">
                <h3>📍 Localização</h3>
                <p>Rua das Flores, 123 – Centro<br>São Paulo – SP, CEP 01310-000</p>

                <h3 style="margin-top: 1.5rem;">📧 E-mail</h3>
                <p><a href="mailto:contato@acaocidada.org.br">contato@acaocidada.org.br</a></p>

                <h3 style="margin-top: 1.5rem;">📞 Telefone</h3>
                <p><a href="tel:+551100000000">(11) 0000-0000</a></p>

                <h3 style="margin-top: 1.5rem;">🕐 Horário de Atendimento</h3>
                <p>Segunda a Sexta: 8h às 18h<br>Sábado: 8h às 12h</p>
            </div>

        </div>
    </section>

    <footer>
        <p><strong>Instituto Ação Cidadã</strong></p>
        <p>Educação · Inclusão · Diversidade</p>
        <p>© 2025 Instituto Ação Cidadã · Todos os direitos reservados</p>
    </footer>

</body>
</html>
