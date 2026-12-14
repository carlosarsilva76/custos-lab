# Custos laboratoriais (custos-lab)

PWA de ficheiro único para calcular custos laboratoriais de reabilitação sobre implantes (Dentalsaúde).
Mesma arquitetura das outras apps: GitHub Pages (carlosarsilva76) + Supabase.

## Ficheiros
- `index.html` — toda a app (HTML, CSS, JS). Supabase JS 2.45.4 via jsDelivr.
- `manifest.webmanifest`, `sw.js` (network-first; nunca guarda pedidos ao Supabase), `icon-192-v2.png`, `icon-512-v2.png` (nomes com -v2 para os aparelhos irem buscar o ícone novo).
- `supabase_setup.sql` — tabelas `lab_precos` e `lab_precos_hist`, RLS só para `authenticated`, preços iniciais.

## Modelo de cálculo
- Preços sem IVA por `id` fixo (ocor, acor, oacr, ocar, oara, ohib, ahib, jhib, mua, mur, par, int, ppr, ana, pla). IVA 6% exceto análogos e parafusos de laboratório (23%).
- Provisória fresada: coroas × preço do lab + MU (angulados/retos) + 1 parafuso protético por MU + 1 interface rotativa por implante + (opcional) análogo + 2 parafusos lab por implante.
- Acrílico carga imediata (Oraltek): 10 dentes + carga imediata + reforço de arame (por arcada) + MU + parafusos + 1 pilar provisório MU por implante (+ análogos opcionais).
- Híbrida final: preço do lab por arcada + MU + parafusos. No plano completo os MU contam uma só vez.
- Ao adicionar um preço novo: acrescentar em `DEF` no JS **e** em `supabase_setup.sql`.

## Regras
- Login real (Supabase Auth); a chave anon fica em localStorage do aparelho (`custoslab-sb`).
- Cada alteração de preço faz upsert em `lab_precos` e insere em `lab_precos_hist` (antes/depois, quem, quando).
- iOS: nada de `onmousedown` inline nem `onblur` a fechar dropdowns. Testar sempre no iPhone.
- Subir o nome da cache em `sw.js` (`custos-lab-vN`) quando houver alterações grandes.

## Aspeto (desde 13/12/2026)
- Cores da Stock de Implantes: azul-noite `#111A2E`/`#1B2B4E` (cabeçalho), azul-real `#2B5BC8` (botões, melhor opção), ciano `#2F9CBA` (apoio). Vermelho/amarelo só para erros e avisos.
- Letras: Fraunces (títulos) e Outfit (texto), como as outras apps.
- Ícone: coroa sobre implante com €, melhorado no Canva (design DAHdpliJjNs). Original em `icon-1024.png`; os PNG de 512 e 192 saem dele com `sips -z`. O primeiro desenho ficou em `icon_v1_desenho.svg`.

## Ecrã inicial (desde 14/12/2026)
- Ao entrar aparecem 4 botões quadrados em relevo (`.tile`): 1 coroa sobre implante, Ponte sobre implantes, Híbrida sobre implantes, Locators. Imagens `sol-*.jpg` (512px), geradas no Canva no estilo do ícone.
- Só a Híbrida tem função: abre `#hibrida` (a calculadora em `#hib`); "← Início" volta. Os outros 3 têm a etiqueta "Em breve".
- Para dar função a uma solução nova: trocar o `<div class="tile soon">` por `<a class="tile go" href="#nome">`, criar o bloco do ecrã e acrescentá-lo em `route()`.
