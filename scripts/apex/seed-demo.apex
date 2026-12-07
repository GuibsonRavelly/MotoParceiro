// Dados de demonstração do MotoParceiro.
// Idempotente: pode ser executado mais de uma vez sem duplicar registros.
// Uso: sf apex run --file scripts/apex/seed-demo.apex -o <alias>

List<OficinaParceira__c> oficinas = [
    SELECT Id
    FROM OficinaParceira__c
    WHERE Name = 'Moto Center JP'
    LIMIT 1
];

OficinaParceira__c oficina;
if (oficinas.isEmpty()) {
    oficina = new OficinaParceira__c(
        Name = 'Moto Center JP',
        Status__c = 'Ativa',
        Cidade__c = 'João Pessoa',
        Estado__c = 'PB',
        Bairro__c = 'Manaíra',
        Logradouro__c = 'Av. Gov. Flávio Ribeiro Coutinho',
        Numero__c = '1000',
        CEP__c = '58037-000',
        Telefone__c = '(83) 99999-0000',
        E_mail__c = 'contato@motocenterjp.com.br',
        Latitude__c = -7.0965,
        Longitude__c = -34.8370
    );
    insert oficina;
    System.debug('Oficina criada: ' + oficina.Id);
} else {
    oficina = oficinas[0];
    System.debug('Oficina já existia: ' + oficina.Id);
}

List<Motociclista__c> motociclistas = [
    SELECT Id
    FROM Motociclista__c
    WHERE Numero_Associado__c = 'MP-0001'
    LIMIT 1
];

if (motociclistas.isEmpty()) {
    Motociclista__c motociclista = new Motociclista__c(
        Name = 'Carlos Silva',
        Status__c = 'Ativo',
        E_mail__c = 'carlos.silva@exemplo.com',
        Telefone__c = '(83) 98888-0000',
        Cidade__c = 'João Pessoa',
        Numero_Associado__c = 'MP-0001'
    );
    insert motociclista;
    System.debug('Motociclista criado: ' + motociclista.Id);
} else {
    System.debug('Motociclista já existia: ' + motociclistas[0].Id);
}

List<Beneficio__c> beneficios = [
    SELECT Id
    FROM Beneficio__c
    WHERE Codigo_do_Voucher__c = 'MP-2026-0001'
    LIMIT 1
];

if (beneficios.isEmpty()) {
    Beneficio__c beneficio = new Beneficio__c(
        Name = 'Troca de óleo com 20% de desconto',
        Tipo_de_Beneficio__c = 'Desconto Percentual',
        Valor_do_Desconto__c = 20,
        Status__c = 'Ativo',
        Data_de_Inicio__c = Date.today(),
        Data_de_Validade__c = Date.today().addDays(90),
        Codigo_do_Voucher__c = 'MP-2026-0001',
        Descricao__c = 'Desconto de 20% na troca de óleo para motociclistas associados.',
        Limite_de_Utilizacao__c = 3,
        Oficina_Parceira__c = oficina.Id
    );
    insert beneficio;
    System.debug('Benefício criado: ' + beneficio.Id);
} else {
    System.debug('Benefício já existia: ' + beneficios[0].Id);
}
