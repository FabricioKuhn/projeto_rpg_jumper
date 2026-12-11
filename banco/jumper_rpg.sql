-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 12/12/2026 às 00:05
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `jumper_rpg`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `herois`
--

CREATE TABLE `herois` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `classe` varchar(50) NOT NULL,
  `raca` enum('Humano','Elfo','Anão','Orc') NOT NULL,
  `nivel` varchar(50) DEFAULT '0',
  `bio` text NOT NULL,
  `hp_maximo` int(11) NOT NULL,
  `hp_atual` int(11) NOT NULL DEFAULT 0,
  `avatar` varchar(255) DEFAULT 'avatar-atual.jpg',
  `ataque` int(11) NOT NULL DEFAULT 10,
  `defesa` int(11) NOT NULL DEFAULT 10,
  `usuario_id` int(11) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `herois`
--

INSERT INTO `herois` (`id`, `nome`, `classe`, `raca`, `nivel`, `bio`, `hp_maximo`, `hp_atual`, `avatar`, `ataque`, `defesa`, `usuario_id`, `criado_em`) VALUES
(1, 'Aragorn', 'Guerreiro', '', '98', '16º Chefe dos Dúnedain do Norte e o legítimo herdeiro dos tronos de Arnor e Gondor.', 150, 20, 'avatar-atual.jpg', 17, 19, 1, '2026-11-17 22:23:43'),
(2, 'Legolas', 'Arqueiro', 'Elfo', '14', 'Legolas era um elfo sindar que se juntou à Sociedade do Anel na Terceira Era . Filho do rei élfico Thranduil da Floresta das Trevas , Legolas era o príncipe da Floresta das Trevas, um mensageiro e um mestre arqueiro . Com sua visão aguçada, audição sensível e excelente habilidade com o arco, Legolas foi valioso para a Sociedade em sua jornada pela Terra-média . Ele era conhecido por ter se tornado amigo do anão Gimli , apesar de suas antigas diferenças.', 250, 0, 'avatar-atual.jpg', 14, 23, 1, '2026-11-08 22:23:43'),
(3, 'Fabricio Kuhn', 'Guerreiro', 'Humano', '17', 'grande guerreiro', 100, 100, 'uploads/avatar_3.png', 24, 24, 1, '2026-10-30 22:23:43'),
(4, 'Legolas', 'guerreiro', 'Humano', '10', '', 100, 100, 'avatar-atual.jpg', 16, 17, 1, '2026-10-21 22:23:43'),
(5, 'Legolas1', 'asd', 'Humano', '1', '', 100, 100, 'avatar-atual.jpg', 10, 11, 1, '2026-10-12 22:23:43'),
(6, 'Joeslito', 'Mago', 'Anão', '13', 'Cara foda', 150, 10, 'avatar-atual.jpg', 10, 10, 2, '2026-10-03 22:23:43'),
(7, 'jsoeteis', 'Mago', 'Anão', '1', 'teste', 100, 100, 'uploads/avatar_7.webp', 10, 10, 2, '2026-09-24 22:23:43');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens`
--

CREATE TABLE `itens` (
  `id` int(11) NOT NULL,
  `heroi_id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo` enum('Arma','Armadura','Acessório','Poção') NOT NULL,
  `bonus_ataque` int(11) NOT NULL DEFAULT 0,
  `bonus_defesa` int(11) NOT NULL DEFAULT 0,
  `quantidade` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `itens`
--

INSERT INTO `itens` (`id`, `heroi_id`, `nome`, `tipo`, `bonus_ataque`, `bonus_defesa`, `quantidade`) VALUES
(1, 1, 'Espada Longa', 'Arma', 15, 0, 1),
(2, 1, 'Escudo de Ferro', 'Armadura', 0, 10, 1),
(3, 1, 'Poção de Vida', 'Poção', 0, 0, 3),
(4, 6, 'espada', 'Arma', 50, 0, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `nick` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `senha_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `nick`, `email`, `senha_hash`) VALUES
(1, 'Fabricio', 'FK7', 'admin@guilda.com', '$2y$10$aSSHxXjsutzxzjk.XVNGVeXGduOFl6l49t5RDib0Tp6fSWfzicFeG'),
(2, 'Fabriciok', 'fabricio', 'fabricio@codeforce.com.br', '$2y$10$PICGe5/gl0DbPck950kMUeQ5O6YtFXAAeGSzCMpM.EkUOcAQ3Aqu.');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `herois`
--
ALTER TABLE `herois`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `itens`
--
ALTER TABLE `itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `heroi_id` (`heroi_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `herois`
--
ALTER TABLE `herois`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `itens`
--
ALTER TABLE `itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `herois`
--
ALTER TABLE `herois`
  ADD CONSTRAINT `herois_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `itens`
--
ALTER TABLE `itens`
  ADD CONSTRAINT `itens_ibfk_1` FOREIGN KEY (`heroi_id`) REFERENCES `herois` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
