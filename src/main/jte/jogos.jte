@param java.util.List<com.example.campeonatosjogos.Jogo> jogos

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jogos cadastrados</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

<header>
    <nav>
        <a href="/" class="logo">🎮 Campeonatos de Jogos</a>

        <div class="menu">
            <a href="/">Início</a>
            <a href="/jogos">Jogos</a>
            <a href="/jogos/novo">Novo Jogo</a>
            <a href="/partidas">Partidas</a>
            <a href="/partidas/nova">Nova Partida</a>
        </div>
    </nav>
</header>

<main>
    <section class="conteudo">
        <h1>Jogos cadastrados</h1>
        <p>Confira os jogos disponíveis para organizar as partidas.</p>

        @if (jogos.isEmpty())
            <p class="vazio">Nenhum jogo cadastrado ainda.</p>
        @else
            <table>
                <thead>
                <tr>
                    <th>#</th>
                    <th>Nome</th>
                    <th>Gênero</th>
                    <th>Jogadores</th>
                </tr>
                </thead>

                <tbody>
                @for (var j : jogos)
                    <tr>
                        <td>${j.getId()}</td>
                        <td>${j.getNome()}</td>
                        <td>${j.getGenero()}</td>
                        <td>${j.getJogadores()}</td>
                    </tr>
                @endfor
                </tbody>
            </table>
        @endif

        <a href="/jogos/novo" class="botao">Cadastrar novo jogo</a>
        <a href="/" class="botao">Voltar ao início</a>
    </section>
</main>

</body>
</html>