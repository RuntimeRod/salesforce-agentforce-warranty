# Lumina Assistência (Agentforce)

Lightning app **Lumina Assistência** na **mesma org** do portfólio e do Clima
(`portfolio-app`). Este repo está pronto para começar a construção: Agentforce
de pós-venda/garantia ainda **não** está implementado (sem objetos, invocáveis
ou tópicos).

## Como subir o app vazio

```bash
sf org login web --alias portfolio-app
./scripts/deploy.sh portfolio-app
```

Permission set: `Lumina_Agentforce_User`. App Launcher → Lumina Assistência.

## Próximo passo

Objetos `Customer__c` / `Equipment__c` / `Known_Issue__c`, invocáveis Apex e
tópicos do Agent (ver plano no chat: serial `LM-`, garantia 24 meses, Case sem
duplicar).
