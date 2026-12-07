# MotoParceiro — Guia de instalação

Passo a passo para subir o projeto em uma org Developer limpa.

## Pré-requisitos

- [Salesforce CLI](https://developer.salesforce.com/tools/salesforcecli) instalado (`sf --version`).
- Uma org Developer Edition criada em [developer.salesforce.com/signup](https://developer.salesforce.com/signup).

## 1. Autorizar a org

```bash
sf org login web --alias MotoParceiroDev --set-default
```

## 2. Validar antes de aplicar

```bash
sf project deploy start --dry-run --test-level RunLocalTests -o MotoParceiroDev
```

## 3. Deploy completo

```bash
sf project deploy start --test-level RunLocalTests -o MotoParceiroDev
```

O deploy cria os três objetos (`Motociclista__c`, `OficinaParceira__c`, `Beneficio__c`), os campos, as regras de validação, a classe `BeneficioService` com os testes e os permission sets.

## 4. Atribuir o permission set (obrigatório)

```bash
sf org assign permset --name MotoParceiro_Operador -o MotoParceiroDev
```

**Não pule este passo.** O deploy de metadado cria os campos, mas **não concede Field-Level Security (FLS)**. Sem o permission set, os campos opcionais continuam existindo no Setup e desaparecem da API:

- não aparecem no `describe`;
- o SOQL responde `No such column 'E_mail__c' on entity 'Motociclista__c'`;
- o Apex não compila quando consulta o campo.

Campos marcados como `required` são a exceção: eles não podem ter FLS revogado, então aparecem mesmo sem o permission set — o que faz o sintoma parecer um problema só de alguns campos.

## 5. Dados de demonstração

```bash
sf apex run --file scripts/apex/seed-demo.apex -o MotoParceiroDev
```

Cria uma oficina ("Moto Center JP"), um motociclista ("Carlos Silva") e um benefício com voucher `MP-2026-0001`. O script é idempotente.

## 6. Conferir

```bash
sf apex run test --tests BeneficioServiceTest -o MotoParceiroDev --result-format human --wait 10
```

Resultado esperado: 9 testes, 0 falhas, cobertura de 100% em `BeneficioService`.

## Solução de problemas

- **`No such column` em um campo que existe no repositório e aparece no Setup:** falta FLS. Rode o passo 4 (ou confira o permission set atribuído ao usuário). Não é problema de schema da org.
- **Deploy de classe sem cobertura:** rode os testes com `--test-level RunLocalTests`.
