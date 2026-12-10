@param java.util.List<com.example.campeonatosjogos.Partida> partidas

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Partidas cadastradas</title>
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

        <h1>Partidas cadastradas</h1>
        <p>Confira as partidas que foram organizadas.</p>

        @if (partidas.isEmpty())

            <p class="vazio">Nenhuma partida cadastrada ainda.</p>

        @else

            @for (var p : partidas)

                <div class="card">
                    <h2>${p.getNome()}</h2>

                    <p><strong>Jogo:</strong> ${p.getJogo().getNome()}</p>

                    <p><strong>Participantes:</strong> ${p.getParticipantes()}</p>

                    <p><strong>Data:</strong> ${p.getData().toString()}</p>

                    <p><strong>Modalidade:</strong> ${p.getModalidade()}</p>
                </div>

            @endfor

        @endif

        <a href="/partidas/nova" class="botao">Nova partida</a>
        <a href="/" class="botao">Voltar ao início</a>

    </section>
</main>

</body>
</html>