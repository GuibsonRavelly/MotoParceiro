/**
 * Testes da regra de cálculo de desconto do MotoParceiro.
 *
 * Cobre o caminho feliz (0%, 50%, 100%), arredondamento e os cenários
 * negativos (entradas nulas, valor negativo e percentual fora da faixa).
 */
@IsTest
private class BeneficioServiceTest {
    @IsTest
    static void deveCalcularDescontoDeCinquentaPorCento() {
        Decimal desconto = BeneficioService.calcularDesconto(200.00, 50);

        Assert.areEqual(
            Decimal.valueOf('100.00'),
            desconto,
            'Metade de 200 deve ser 100.'
        );
    }

    @IsTest
    static void deveCalcularDescontoZero() {
        Decimal desconto = BeneficioService.calcularDesconto(150.00, 0);

        Assert.areEqual(
            Decimal.valueOf('0.00'),
            desconto,
            'Percentual zero deve gerar desconto zero.'
        );
    }

    @IsTest
    static void deveCalcularDescontoIntegral() {
        Decimal desconto = BeneficioService.calcularDesconto(89.90, 100);

        Assert.areEqual(
            Decimal.valueOf('89.90'),
            desconto,
            'Percentual 100 deve devolver o valor integral.'
        );
    }

    @IsTest
    static void deveArredondarParaDuasCasas() {
        Decimal desconto = BeneficioService.calcularDesconto(199.99, 15);

        Assert.areEqual(
            Decimal.valueOf('30.00'),
            desconto,
            '29,9985 deve ser arredondado para 30,00.'
        );
    }

    @IsTest
    static void deveRejeitarValorNulo() {
        try {
            BeneficioService.calcularDesconto(null, 10);
            Assert.fail('Era esperada IllegalArgumentException para valor nulo.');
        } catch (IllegalArgumentException e) {
            Assert.isTrue(
                e.getMessage().contains('valor'),
                'A mensagem deve citar o valor.'
            );
        }
    }

    @IsTest
    static void deveRejeitarPercentualNulo() {
        try {
            BeneficioService.calcularDesconto(100.00, null);
            Assert.fail(
                'Era esperada IllegalArgumentException para percentual nulo.'
            );
        } catch (IllegalArgumentException e) {
            Assert.isTrue(
                e.getMessage().contains('percentual'),
                'A mensagem deve citar o percentual.'
            );
        }
    }

    @IsTest
    static void deveRejeitarValorNegativo() {
        try {
            BeneficioService.calcularDesconto(-1.00, 10);
            Assert.fail(
                'Era esperada IllegalArgumentException para valor negativo.'
            );
        } catch (IllegalArgumentException e) {
            Assert.isTrue(
                e.getMessage().contains('negativo'),
                'A mensagem deve indicar valor negativo.'
            );
        }
    }

    @IsTest
    static void deveRejeitarPercentualNegativo() {
        try {
            BeneficioService.calcularDesconto(100.00, -1);
            Assert.fail(
                'Era esperada IllegalArgumentException para percentual negativo.'
            );
        } catch (IllegalArgumentException e) {
            Assert.isTrue(
                e.getMessage().contains('entre 0 e 100'),
                'A mensagem deve indicar a faixa válida.'
            );
        }
    }

    @IsTest
    static void deveRejeitarPercentualAcimaDeCem() {
        try {
            BeneficioService.calcularDesconto(100.00, 101);
            Assert.fail(
                'Era esperada IllegalArgumentException para percentual acima de 100.'
            );
        } catch (IllegalArgumentException e) {
            Assert.isTrue(
                e.getMessage().contains('entre 0 e 100'),
                'A mensagem deve indicar a faixa válida.'
            );
        }
    }
}
