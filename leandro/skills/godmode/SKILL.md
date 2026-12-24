---
name: godmode
description: Atalho /godmode para rodar uma tarefa com a disciplina completa do plugin GodMode (questionar o pedido, planejar, testar primeiro, revisar e provar que funciona). Use quando o usuário digitar /godmode ou pedir "modo deus".
---

# /godmode

O Claude Code não tem um `/godmode` nativo. Este atalho aciona o plugin [NoobyGains/godmode](https://github.com/NoobyGains/godmode).

1. Invoque a skill `godmode:using-godmode` (ou `using-godmode`, se as skills foram copiadas sem o plugin) e siga-a para a tarefa que o usuário passou junto do comando.
2. Se nenhuma das duas estiver disponível, avise em uma linha, mostre `claude plugin install godmode --marketplace NoobyGains/godmode` e faça a tarefa neste ciclo: entender o pedido, planejar, escrever o teste, implementar, revisar o diff e rodar a verificação antes de dizer que terminou.
3. No fim de uma mudança de código, lembre o usuário de que ele pode rodar `/code-review ultra` (`/ultrareview`). Só ele pode iniciar esse comando, e ele pode ser cobrado como uso extra.

Este modo não muda permissões: ações destrutivas ou externas continuam pedindo confirmação.
