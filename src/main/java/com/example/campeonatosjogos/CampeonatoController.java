package com.example.campeonatosjogos;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Controller
public class CampeonatoController {

    private final List<Jogo> jogos = new ArrayList<>();
    private final List<Partida> partidas = new ArrayList<>();

    private int proximoIdJogo = 1;
    private int proximoIdPartida = 1;

    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("jogos", jogos.size());
        model.addAttribute("partidas", partidas.size());
        return "index";
    }

    @GetMapping("/jogos/novo")
    public String novoJogo() {
        return "jogo-form";
    }

    @PostMapping("/jogos")
    public String salvarJogo(
            @RequestParam String nome,
            @RequestParam String genero,
            @RequestParam int jogadores) {

        Jogo jogo = new Jogo();
        jogo.setId(proximoIdJogo++);
        jogo.setNome(nome);
        jogo.setGenero(genero);
        jogo.setJogadores(jogadores);

        jogos.add(jogo);

        return "redirect:/jogos";
    }

    @GetMapping("/jogos")
    public String listarJogos(Model model) {
        model.addAttribute("jogos", jogos);
        return "jogos";
    }

    @GetMapping("/partidas/nova")
    public String novaPartida(Model model) {
        model.addAttribute("jogos", jogos);
        return "partida-form";
    }

    @PostMapping("/partidas")
    public String salvarPartida(
            @RequestParam String nome,
            @RequestParam int participantes,
            @RequestParam("data")
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate data,
            @RequestParam String modalidade,
            @RequestParam int jogoId) {

        Jogo jogoEscolhido = null;

        for (Jogo jogo : jogos) {
            if (jogo.getId() == jogoId) {
                jogoEscolhido = jogo;
                break;
            }
        }

        if (jogoEscolhido == null) {
            return "redirect:/partidas/nova";
        }

        Partida partida = new Partida();
        partida.setId(proximoIdPartida++);
        partida.setNome(nome);
        partida.setParticipantes(participantes);
        partida.setData(data);
        partida.setModalidade(modalidade);
        partida.setJogo(jogoEscolhido);

        partidas.add(partida);

        return "redirect:/partidas";
    }

    @GetMapping("/partidas")
    public String listarPartidas(Model model) {
        model.addAttribute("partidas", partidas);
        return "partidas";
    }

    @PostMapping("/partidas/{id}/excluir")
    public String excluirPartida(@PathVariable int id) {
        partidas.removeIf(partida -> partida.getId() == id);
        return "redirect:/partidas";
    }
}