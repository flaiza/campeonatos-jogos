@param java.util.List<com.example.campeonatosjogos.Jogo> jogos

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nova Partida</title>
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
        <h1>Marcar nova partida</h1>
        <p>Preencha as informações para organizar uma partida.</p>

        @if (jogos.isEmpty())
            <p class="vazio">
                Você ainda não cadastrou nenhum jogo.
                Cadastre um jogo antes de marcar uma partida.
            </p>
            <a href="/jogos/novo" class="botao">Cadastrar jogo</a>
        @else
            <form action="/partidas" method="post">

                <label for="nome">Nome da partida:</label>
                <input type="text" id="nome" name="nome" required>

                <label for="participantes">Quantidade de participantes:</label>
                <input type="number" id="participantes" name="participantes"
                       min="1" required>

                <label for="data">Data da partida:</label>
                <input type="date" id="data" name="data" required>

                <label for="modalidade">Modalidade:</label>
                <select id="modalidade" name="modalidade" required>
                    <option value="">Selecione</option>
                    <option value="Individual">Individual</option>
                    <option value="Dupla">Dupla</option>
                    <option value="Equipe">Equipe</option>
                </select>

                <label for="jogoId">Jogo:</label>
                <select id="jogoId" name="jogoId" required>
                    <option value="">Selecione um jogo</option>

                    @for (var jogo : jogos)
                        <option value="${jogo.getId()}">
                            ${jogo.getNome()}
                        </option>
                    @endfor
                </select>

                <button type="submit" class="botao">Salvar partida</button>
                <a href="/" class="botao">Cancelar</a>

            </form>
        @endif
    </section>
</main>

</body>
</html>