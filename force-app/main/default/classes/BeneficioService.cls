/**
 * Serviço de domínio para cálculo de benefícios do MotoParceiro.
 *
 * Concentra a regra de desconto percentual aplicada sobre um valor.
 * A classe é stateless e não acessa banco de dados, por isso usa
 * `with sharing` apenas como padrão de segurança para futuras evoluções.
 */
public with sharing class BeneficioService {
    /**
     * Calcula o valor do desconto a partir de um valor e de um percentual.
     *
     * @param valor      Valor original (não pode ser nulo nem negativo).
     * @param percentual Percentual de desconto entre 0 e 100 (não pode ser nulo).
     * @return Valor do desconto com duas casas decimais, arredondado para cima
     *         quando a terceira casa for maior ou igual a 5.
     * @throws IllegalArgumentException quando algum parâmetro é inválido.
     */
    public static Decimal calcularDesconto(Decimal valor, Decimal percentual) {
        if (valor == null) {
            throw new IllegalArgumentException('O valor não pode ser nulo.');
        }
        if (percentual == null) {
            throw new IllegalArgumentException('O percentual não pode ser nulo.');
        }
        if (valor < 0) {
            throw new IllegalArgumentException('O valor não pode ser negativo.');
        }
        if (percentual < 0 || percentual > 100) {
            throw new IllegalArgumentException(
                'O percentual deve estar entre 0 e 100.'
            );
        }

        Decimal desconto = (valor * percentual) / 100;
        return desconto.setScale(2, RoundingMode.HALF_UP);
    }
}
