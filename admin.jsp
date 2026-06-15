<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.io.*,java.util.*" %>
<%
    // ---- LOGIN COM SESSÃO ----
    String SENHA_ADMIN = "iac2025";
    String senhaDigitada = request.getParameter("senha");
    boolean logado = Boolean.TRUE.equals(session.getAttribute("adminLogado"));

    if (senhaDigitada != null && senhaDigitada.equals(SENHA_ADMIN)) {
        session.setAttribute("adminLogado", true);
        logado = true;
    }

    // ---- LÊ OS ARQUIVOS DE DADOS ----
    String pasta = application.getRealPath("/dados");
    List<String[]> voluntarios = new ArrayList<>();
    List<String[]> contatos    = new ArrayList<>();

    if (logado) {
        // Lê voluntários
        File arqVol = new File(pasta + File.separator + "voluntarios.txt");
        if (arqVol.exists()) {
            BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(arqVol), "UTF-8"));
            String linha;
            while ((linha = br.readLine()) != null) {
                if (!linha.trim().isEmpty()) {
                    voluntarios.add(linha.split("\\|", -1));
                }
            }
            br.close();
        }

        // Lê contatos
        File arqCon = new File(pasta + File.separator + "contatos.txt");
        if (arqCon.exists()) {
            BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(arqCon), "UTF-8"));
            String linha;
            while ((linha = br.readLine()) != null) {
                if (!linha.trim().isEmpty()) {
                    contatos.add(linha.split("\\|", -1));
                }
            }
            br.close();
        }
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Painel Admin - Instituto Ação Cidadã</title>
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

    <% if (!logado) { %>

        <%-- TELA DE LOGIN --%>
        <div class="hero" style="min-height: 100vh; display: flex; align-items: center; justify-content: center; flex-direction: column; padding: 2rem;">
            <div style="background: white; border-radius: 16px; padding: 2.5rem; width: 100%; max-width: 380px; box-shadow: 0 8px 32px rgba(0,0,0,0.25); text-align: center;">
                <div style="font-size: 2.5rem; margin-bottom: 0.5rem;">🔒</div>
                <h2 style="color: #1a6e35; margin-bottom: 0.4rem;">Área Restrita</h2>
                <p style="color: #666; font-size: 0.9rem; margin-bottom: 1.5rem;">Informe a senha para acessar o painel</p>

                <% if (senhaDigitada != null && !senhaDigitada.equals(SENHA_ADMIN)) { %>
                    <div class="alert alert-error" style="margin-bottom: 1rem;">
                        Senha incorreta. Tente novamente.
                    </div>
                <% } %>

                <form method="POST" action="admin.jsp">
                    <div class="form-group" style="text-align: left;">
                        <label for="senha">Senha</label>
                        <input type="password" id="senha" name="senha" placeholder="Digite a senha">
                    </div>
                    <button type="submit" class="btn-submit">Entrar</button>
                </form>
                <a href="index.html" style="
                    display: inline-block;
                    margin-top: 1rem;
                    color: #666;
                    font-size: 0.9rem;
                    text-decoration: none;
                ">← Voltar ao início</a>
            </div>
        </div>

    <% } else { %>

        <%-- PAINEL ADMINISTRATIVO --%>
        <div class="hero" style="padding: 3.5rem 2rem;">
            <h1 style="font-size: 2rem;">Painel Administrativo</h1>
            <p>Visualize os cadastros de voluntários e mensagens de contato</p>
        </div>

        <%-- TABELA DE VOLUNTÁRIOS --%>
        <section>
            <div class="admin-header">
                <div>
                    <h2 class="section-title" style="text-align: left; margin-bottom: 0.2rem;">Voluntários Cadastrados</h2>
                    <p style="color: #666; font-size: 0.9rem;"><%= voluntarios.size() %> registro(s) encontrado(s)</p>
                </div>
                <a href="admin.jsp?limpar=voluntarios" class="btn-limpar"
                   onclick="return confirm('Apagar todos os voluntários?')">🗑 Limpar</a>
            </div>

            <% if (voluntarios.isEmpty()) { %>
                <div class="vazio">Nenhum voluntário cadastrado ainda.</div>
            <% } else { %>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Nome</th>
                                <th>E-mail</th>
                                <th>Telefone</th>
                                <th>Mensagem</th>
                                <th>Data</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (int i = 0; i < voluntarios.size(); i++) {
                                String[] v = voluntarios.get(i); %>
                            <tr>
                                <td><%= i + 1 %></td>
                                <td><%= v.length > 0 ? v[0] : "" %></td>
                                <td><%= v.length > 1 ? v[1] : "" %></td>
                                <td><%= v.length > 2 && !v[2].isEmpty() ? v[2] : "—" %></td>
                                <td><%= v.length > 3 && !v[3].isEmpty() ? v[3] : "—" %></td>
                                <td><%= v.length > 4 ? v[4] : "" %></td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </section>

        <%-- TABELA DE CONTATOS --%>
        <section style="padding-top: 0;">
            <div class="admin-header">
                <div>
                    <h2 class="section-title" style="text-align: left; margin-bottom: 0.2rem;">Mensagens de Contato</h2>
                    <p style="color: #666; font-size: 0.9rem;"><%= contatos.size() %> registro(s) encontrado(s)</p>
                </div>
                <a href="admin.jsp?limpar=contatos" class="btn-limpar"
                   onclick="return confirm('Apagar todas as mensagens?')">🗑 Limpar</a>
            </div>

            <% if (contatos.isEmpty()) { %>
                <div class="vazio">Nenhuma mensagem de contato recebida ainda.</div>
            <% } else { %>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Nome</th>
                                <th>E-mail</th>
                                <th>Assunto</th>
                                <th>Mensagem</th>
                                <th>Data</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (int i = 0; i < contatos.size(); i++) {
                                String[] c = contatos.get(i); %>
                            <tr>
                                <td><%= i + 1 %></td>
                                <td><%= c.length > 0 ? c[0] : "" %></td>
                                <td><%= c.length > 1 ? c[1] : "" %></td>
                                <td><%= c.length > 2 && !c[2].isEmpty() ? c[2] : "—" %></td>
                                <td><%= c.length > 3 ? c[3] : "" %></td>
                                <td><%= c.length > 4 ? c[4] : "" %></td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </section>

        <section style="padding-top: 0; text-align: right; max-width: 1100px; margin: 0 auto; padding-right: 2rem;">
            <a href="admin.jsp?logout=1" style="color: #c62828; font-size: 0.9rem; text-decoration: none;">
                Sair da sessão →
            </a>
        </section>

    <% } %>

    <script src="accessibility.js"></script>

    <%
        // ---- LOGOUT ----
        if ("1".equals(request.getParameter("logout"))) {
            session.removeAttribute("adminLogado");
            response.sendRedirect("admin.jsp");
        }

        // ---- LIMPAR ARQUIVOS ----
        String limpar = request.getParameter("limpar");
        if (logado && limpar != null) {
            String arquivo = pasta + File.separator + limpar + ".txt";
            new File(arquivo).delete();
            response.sendRedirect("admin.jsp");
        }
    %>

    <footer>
        <p><strong>Instituto Ação Cidadã</strong></p>
        <p>Educação · Inclusão · Diversidade</p>
        <p>© 2025 Instituto Ação Cidadã · Todos os direitos reservados</p>
    </footer>

</body>
</html>
