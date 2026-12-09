Reserva Plus 0.6.1 — patch visual Banco XCMG
Base: https://github.com/celsocaninde/reservaplus (Celso Canindé, GPLv3+).
Não é um plugin completo. Não desinstale o plugin existente.
Arquivos: ajax/events.php, front/calendar.php, js/reservaplus.js, css/reservaplus.css.
Antes de aplicar: confirme versão 0.6.1 e compare os arquivos instalados aos originais/ deste pacote. Se divergirem, não sobrescreva; revise o patch.
Faça backup dos quatro arquivos e do banco. Copie os quatro arquivos em atualizados/ para os caminhos correspondentes na pasta plugins/reservaplus.
Não há atualização de schema, versão do plugin ou alteração de registros.
Limpe cache GLPI e navegador se necessário; valide em homologação.
Testes locais: node --check e 13 verificações de lógica JS. PHP CLI indisponível neste ambiente.
Homologação: confira solicitante e gestor; reservas próprias e de terceiros; criação antiga, reagendamento, horários futuros/em andamento/passados, bloqueios, ordenação (mês/semana/dia/modal), largura de tela móvel e desktop. Compare a data exibida com date_creation. Teste cancelamento e edição apenas com usuários autorizados. Reservas nativas sem metadados não exibem data de criação.
Indicadores são temporais, não comprovam presença/uso efetivo. A data de criação de reservas de terceiros é exibida deliberadamente conforme solicitação. Sem alteração das ações autorizadas.
Reversão: restaure os quatro arquivos de backup, limpe o cache e recarregue.

Revisão 2: o período previsto inclui a data no modal e na visão diária; reservas entre dias exibem as duas datas.
