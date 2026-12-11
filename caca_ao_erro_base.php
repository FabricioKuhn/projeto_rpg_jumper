<?php
// ==========================================
// CAÇA AO ERRO — A Guilda em números
// ==========================================
//
// Este arquivo tem 8 ERROS de pontuação e de digitação.
// Como jogar:
//   1) Abra no navegador (localhost/caca_ao_erro.php) e LEIA a mensagem do PHP.
//   2) Anote a linha que o PHP apontou.
//   3) Procure o erro (às vezes ele está na linha de cima!), corrija e recarregue.
//   4) Anote a linha onde o erro estava de verdade. Repita até aparecer a guilda.
// Resultado final esperado: a lista dos 3 heróis, o poder total (235) e a frase
// "Faltam heróis na guilda!".
// ==========================================
header('Content-Type: text/plain; charset=utf-8');

$guilda = "Guilda Jumper";
$total_poder = 0;

$herois = [
    ['nome' => 'Kael',  'classe' => 'Guerreiro', 'poder' => 80],
    ['nome' => 'Lyra',  'classe' => 'Maga',      'poder' => 95],
    ['nome' => 'Torin', 'classe' => 'Arqueiro',  'poder' => 60],
];

function classificar($poder) {
    if ($poder >= 90) {
        return 'Lendário';
    } elseif ($poder >= 70) {
        return 'Veterano';
    }
    return 'Novato';
}

echo "=== " . $guilda . " ===\n";

foreach ($herois as $heroi) {
    $nivel = classificar($heroi['poder']);
    $total_poder = $total_poder + $heroi['poder'];
    echo $heroi['nome'] . " (" . $heroi['classe'] . ") - " . $nivel . "\n";
}

echo "Poder total:" . $total_poder . "\n";

$quantidade = count($herois);
if ($quantidade == 4) {
    echo "Grupo completo!\n";
} else {
    echo "Faltam heróis na guilda!\n";
}