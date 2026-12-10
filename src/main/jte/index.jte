@param int jogos
@param int partidas

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campeonatos de Jogos</title>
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
    <section class="inicio">

        <h1>Qual vai ser a próxima partida? 🏆</h1>

        <p>
            Escolha os jogos favoritos e combine
            as partidas da turma.
        </p>

        <div class="contadores">

            <div class="contador">
                <h2>${jogos}</h2>
                <p>Jogos cadastrados</p>
            </div>

            <div class="contador">
                <h2>${partidas}</h2>
                <p>Partidas marcadas</p>
            </div>

        </div>

        <div class="acoes">
            <a href="/jogos/novo" class="botao">
                1º Cadastrar jogo
            </a>

            <a href="/partidas/nova" class="botao">
                2º Marcar partida
            </a>
        </div>

    </section>
</main>

</body>
</html>