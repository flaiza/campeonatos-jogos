<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Novo Jogo</title>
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
    <section class="formulario">

        <h1>Cadastrar novo jogo 🎮</h1>
        <p>Adicione um jogo para organizar as partidas.</p>

        <form method="post" action="/jogos">

            <label>Nome do jogo *</label>
            <input
                    type="text"
                    name="nome"
                    placeholder="Ex: Rocket League"
                    required
            >

            <label>Gênero</label>
            <input
                    type="text"
                    name="genero"
                    placeholder="Ex: Esporte"
            >

            <label>Jogadores por partida</label>
            <input
                    type="number"
                    name="jogadores"
                    placeholder="Ex: 6"
                    min="1"
                    required
            >

            <div class="acoes">
                <button type="submit" class="botao">
                    Salvar jogo
                </button>

                <a href="/jogos" class="botao cancelar">
                    Cancelar
                </a>
            </div>

        </form>

    </section>
</main>

</body>
</html>