
import 'package:flutter/material.dart';
import 'agenda_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controladores dos campos.
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  // Controla a senha e o modo da tela.
  bool mostrarSenha = false;
  bool modoCadastro = false;

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  // Exibe mensagens de validação.
  void mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: const Color(0xFF594B70),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Valida os campos e abre a agenda.
  void realizarAcesso() {
    final email = emailController.text.trim();
    final senha = senhaController.text;

    if (email.isEmpty || senha.isEmpty) {
      mostrarMensagem('Preencha todos os campos.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      mostrarMensagem('Digite um e-mail válido.');
      return;
    }

    if (senha.length < 6) {
      mostrarMensagem('A senha deve ter pelo menos 6 caracteres.');
      return;
    }

    // Acesso demonstrativo, sem autenticação real.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const AgendaPage(),
      ),
    );
  }

  // Constrói os campos de entrada.
  Widget construirCampo({
    required String titulo,
    required String dica,
    required TextEditingController controller,
    required IconData icone,
    bool campoSenha = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            color: Color(0xFF594B70),
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: campoSenha && !mostrarSenha,
          keyboardType: campoSenha
              ? TextInputType.text
              : TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: dica,
            prefixIcon: Icon(
              icone,
              color: const Color(0xFF9B8AB8),
            ),
            suffixIcon: campoSenha
                ? IconButton(
              onPressed: () {
                setState(() {
                  mostrarSenha = !mostrarSenha;
                });
              },
              icon: Icon(
                mostrarSenha
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
                color: const Color(0xFF9B8AB8),
              ),
            )
                : null,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FC),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 24,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 48,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Ícone espacial.
                        Container(
                          height: 76,
                          width: 76,
                          decoration: BoxDecoration(
                            color: const Color(0xFFECE4F7),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9575CD)
                                    .withValues(alpha: 0.12),
                                blurRadius: 18,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.nights_stay_rounded,
                            size: 40,
                            color: Color(0xFF8065A8),
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          'Minha Agenda ✨',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF594B70),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          modoCadastro
                              ? 'Prepare seu espaço para novas aventuras.'
                              : 'Sua galáxia está pronta para novas aventuras.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF9589A5),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Cartão de acesso.
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(22),
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  modoCadastro
                                      ? 'Crie sua conta 🌙'
                                      : 'Bem-vindo(a) de volta!',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF594B70),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  modoCadastro
                                      ? 'Comece a organizar suas missões.'
                                      : 'Entre para continuar sua jornada.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF9B91A8),
                                  ),
                                ),

                                const SizedBox(height: 24),

                                construirCampo(
                                  titulo: 'E-mail',
                                  dica: 'seuemail@email.com',
                                  controller: emailController,
                                  icone: Icons.mail_outline_rounded,
                                ),

                                const SizedBox(height: 18),

                                construirCampo(
                                  titulo: 'Senha',
                                  dica: 'Digite sua senha',
                                  controller: senhaController,
                                  icone: Icons.lock_outline_rounded,
                                  campoSenha: true,
                                ),

                                const SizedBox(height: 26),

                                // Botão de acesso.
                                SizedBox(
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: realizarAcesso,
                                    child: Text(
                                      modoCadastro
                                          ? 'Cadastrar'
                                          : 'Entrar',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 14),

                                // Alterna entre login e cadastro.
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      modoCadastro = !modoCadastro;
                                    });
                                  },
                                  child: Text(
                                    modoCadastro
                                        ? 'Já possui uma conta? Entrar'
                                        : 'Não tem uma conta? Cadastre-se',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Color(0xFF8065A8),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Wrap evita estouro horizontal no rodapé.
                        const Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 7,
                          runSpacing: 4,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: Color(0xFFB5A4D0),
                            ),
                            Text(
                              'Um pequeno passo para organizar seu universo.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFFA69AAF),
                              ),
                            ),
                            Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: Color(0xFFB5A4D0),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
