# MotoParceiro

Aplicativo Salesforce para gestão de **motociclistas associados**, **oficinas parceiras** e **benefícios de desconto**.

Projeto de portfólio: código e metadados versionados, regra de negócio coberta por testes e instalação reproduzível em uma org Developer limpa.

## Situação atual

| Parte | Estado |
|---|---|
| Modelo de dados (3 objetos, 25 campos) | Pronto e validado em org |
| Regra de desconto (`BeneficioService`) | Pronta, 9 testes, 100% de cobertura |
| Segurança (permission sets) | Pronta (`MotoParceiro_Operador`, `MotoParceiro_Oficina_Management`) |
| Dados de demonstração | Prontos (`scripts/apex/seed-demo.apex`) |
| Interface (app Lightning, LWC) | **Pendente** — hoje o acesso é pela UI padrão do Salesforce |

## Modelo de dados

**`Motociclista__c`** — associado ao programa.
Nome, e-mail, telefone, cidade, número de associado e status (`Ativo`, `Inativo`, `Pendente`).

**`OficinaParceira__c`** — oficina conveniada.
Endereço completo (logradouro, número, bairro, cidade, estado, CEP), telefone, e-mail, coordenadas (latitude/longitude) e status (`Ativa`, `Inativa`, `Pendente`).

**`Beneficio__c`** — benefício oferecido ao associado.
Tipo de benefício, valor do desconto, código do voucher, descrição, data de início, data de validade, limite de utilização, oficina responsável e status (`Ativo`, `Inativo`, `Expirado`).

Três regras de validação: benefício `Ativo` exige oficina parceira, a data de validade não pode ser anterior à de início e o desconto deve ficar entre 0% e 100%.

## Regra de negócio

`BeneficioService.calcularDesconto(valor, percentual)` calcula o desconto com duas casas decimais (`RoundingMode.HALF_UP`) e rejeita entradas inválidas com `IllegalArgumentException`: valor nulo ou negativo, percentual nulo ou fora de 0–100.

A classe é stateless e não acessa banco de dados — por isso `with sharing` funciona apenas como padrão de segurança para futuras evoluções.

## Instalação

O passo a passo completo está em [`docs/SETUP.md`](docs/SETUP.md). Resumo:

```bash
sf org login web --alias MotoParceiroDev --set-default
sf project deploy start --test-level RunLocalTests -o MotoParceiroDev
sf org assign permset --name MotoParceiro_Operador -o MotoParceiroDev
sf apex run --file scripts/apex/seed-demo.apex -o MotoParceiroDev
```

> **Atenção:** atribuir o permission set é obrigatório. O deploy de metadado **não** concede Field-Level Security — sem FLS os campos opcionais existem no Setup mas desaparecem da API (`No such column`).

O seed é idempotente e cria uma oficina ("Moto Center JP"), um motociclista ("Carlos Silva") e um benefício com voucher.

## Estrutura

```
force-app/main/default/
  classes/          BeneficioService + testes
  objects/          Motociclista__c, OficinaParceira__c, Beneficio__c
  permissionsets/   MotoParceiro_Operador, MotoParceiro_Oficina_Management
manifest/           package.xml para deploy via Metadata API
scripts/apex/       seed-demo.apex (dados de demonstração)
docs/               SETUP.md
```

## Ambiente

- Org de demonstração: `MotoParceiroDev` (Developer Edition)
- API: 68.0

## Pendente

- Interface: app Lightning com componentes para motociclistas, oficinas e benefícios.
- Permissões por persona (associado, oficina, operador) em vez de um permission set amplo.
- Testes para as regras de validação e para integrações futuras.
