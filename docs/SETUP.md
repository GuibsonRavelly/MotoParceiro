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

O deploy cria os três objetos (`Motociclista__c`, `OficinaParceira__c`, `Beneficio__c`), os campos, as regras de validação e a classe `BeneficioService` com os testes.

## 4. Dados de demonstração

```bash
sf apex run --file scripts/apex/seed-demo.apex -o MotoParceiroDev
```

Cria uma oficina ("Moto Center JP"), um motociclista ("Carlos Silva") e um benefício com voucher. O script é idempotente.

## 5. Conferir

```bash
sf apex run test --tests BeneficioServiceTest -o MotoParceiroDev --result-format human --wait 10
```

Resultado esperado: 9 testes, 0 falhas, cobertura de 100% em `BeneficioService`.

## Solução de problemas

- **`No such column` ao consultar um campo que existe no repositório:** a org pode estar com o schema travado. Teste com um campo novo; se ele também não aparecer, use uma org limpa.
- **Deploy de classe sem cobertura:** rode os testes com `--test-level RunLocalTests`.
