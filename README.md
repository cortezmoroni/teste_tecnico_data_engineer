# Teste Técnico - Data Engineer | Arruda Consulting

**Autor:** Moroni Cortez

## 1. Objetivo

Desenvolver uma solução de Engenharia de Dados utilizando
a base Northwind, aplicando a arquitetura Medallion
(Bronze, Silver e Gold), com foco em ingestão, transformação,
modelagem dimensional, qualidade e documentação dos dados.

## 2. Tecnologias utilizadas

- Apache Hop
- PostgreSQL 17
- Docker Desktop
- Python 3.12
- dbt Core
- dbt-postgres
- SQL
- Jinja
- Visual Studio Code
- Git e GitHub para versionamento e entrega

## 3. Arquitetura da solução

```mermaid
flowchart TD
    A[PostgreSQL - Northwind] --> B[Apache Hop]
    B --> C[Bronze - Dados brutos]
    C --> D[Silver - Tratamento com dbt]
    D --> E[Gold - Modelagem dimensional]
    E --> F[Consumo analítico]
    D --> G[Testes de qualidade]
    E --> G
```

## 4. Camada Bronze

A ingestão foi desenvolvida utilizando Apache Hop,
com uma abordagem parametrizada para reutilização
do pipeline de carga.

Os dados foram carregados no banco northwind_dw,
no schema bronze, preservando os dados da origem
sem aplicação de regras de negócio.

| Tabela | Registros |
|---|---:|
| raw_customers | 91 |
| raw_orders | 830 |
| raw_order_details | 2155 |
| raw_products | 77 |
| Total | 3153 |

A estratégia utilizada foi carga completa,
com truncamento da tabela de destino antes da carga.

## 5. Camada Silver

A camada Silver foi desenvolvida utilizando dbt
para tratamento e padronização dos dados.

Modelos desenvolvidos:

- stg_customers
- stg_orders
- stg_order_details
- stg_products

Principais tratamentos:

- Padronização dos nomes das colunas.
- Conversão dos tipos de dados.
- Remoção de espaços desnecessários.
- Conversão de strings vazias em NULL.
- Validação de chaves e duplicidades.
- Padronização dos campos monetários.
- Conversão do indicador discontinued para booleano.

## 6. Inconsistências identificadas

Foram identificados 21 pedidos com a data de envio
(shipped_date) nula.

Esses registros foram preservados, pois a ausência
da data pode representar pedidos ainda não enviados.

Campos opcionais do cadastro de clientes também
foram mantidos como NULL, evitando a criação de
informações artificiais.

Não foram identificadas duplicidades nas chaves
dos itens dos pedidos nem pedidos sem cliente
correspondente nas validações realizadas.

## 7. Camada Gold

A camada Gold foi desenvolvida utilizando
modelagem dimensional no formato Star Schema.

| Tabela | Tipo | Registros |
|---|---|---:|
| dm_cliente | Dimensão | 91 |
| dm_produto | Dimensão | 77 |
| dm_calendario | Dimensão | 672 |
| ft_vendas | Fato | 2155 |

A tabela ft_vendas possui granularidade de um
registro por item do pedido.

### Regras de negócio

- Valor bruto = quantidade x preço unitário.
- Valor do desconto = valor bruto x taxa de desconto.
- Valor líquido = valor bruto - valor do desconto.

O valor monetário do desconto foi arredondado
para duas casas decimais por item.

Foi utilizado o preço praticado no pedido,
preservando o valor histórico da venda.

A dimensão calendário foi gerada dinamicamente
a partir da menor e da maior data dos pedidos.

## 8. Qualidade dos dados

Foram implementados testes utilizando dbt:

- not_null
- unique
- relationships

Também foram desenvolvidos testes personalizados:

- assert_unique_order_items
- assert_ft_vendas

Os testes personalizados validam a unicidade
dos itens dos pedidos e a consistência das
regras de negócio da tabela fato.

### Resultado da execução

| Indicador | Resultado |
|---|---:|
| Modelos executados | 8 |
| Testes aprovados | 51 |
| Total de execuções aprovadas | 59 |
| Erros | 0 |
| Avisos | 0 |

## 9. Validação financeira

| Indicador | Valor |
|---|---:|
| Valor bruto | 1.354.458,59 |
| Valor dos descontos | 88.665,83 |
| Valor líquido | 1.265.792,76 |

A comparação entre os itens da Silver e da Gold
não apresentou registros sem correspondência.

## 10. Instruções de execução

### Ambiente

1. Instalar Docker Desktop, Apache Hop e Python.
2. Configurar o PostgreSQL com a base Northwind.
3. Criar o banco northwind_dw.
4. Criar os schemas bronze, silver e gold.
5. Preparar as tabelas raw da Bronze com a estrutura
   correspondente à origem.
6. Configurar as conexões no Apache Hop.

Configuração local utilizada:

- Host: localhost
- Porta: 55432
- Banco de origem: northwind
- Banco de destino: northwind_dw

### Ingestão

Abrir e executar o pipeline bronze_controle.hpl
no Apache Hop, após configurar as conexões
e os parâmetros da ingestão.

### Configuração do dbt

Na pasta principal do projeto, executar:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install dbt-core==1.13.0b1 dbt-postgres==1.11.0
```

Configurar o arquivo profiles.yml no diretório
.local do usuário destinado ao dbt (~/.dbt),
utilizando o perfil northwind_dbt, o banco
northwind_dw e o schema silver.

As credenciais devem ser configuradas localmente
e não devem ser publicadas no GitHub.

### Transformação e testes

```powershell
cd northwind_dbt
dbt debug
dbt build
```

### Documentação e linhagem

```powershell
dbt docs generate
dbt docs serve --port 8080
```

Acessar a documentação em:

http://localhost:8080

A documentação apresenta os modelos, descrições,
colunas, tipos de dados, testes e dependências.

## 11. Melhorias futuras

Com mais tempo, poderiam ser implementados:

- Cargas incrementais.
- Orquestração automatizada de ponta a ponta.
- Monitoramento e alertas de falhas.
- Controle de auditoria das cargas.
- Automatização da configuração do ambiente.
- Integração contínua com GitHub Actions.

## 12. Conclusão

A solução implementada contempla as etapas
de ingestão, tratamento, modelagem dimensional,
qualidade e documentação dos dados, utilizando
a arquitetura Medallion.
## 13. Preparacao de um ambiente novo

### Banco de dados

Utilizar a base Northwind do repositorio
https://github.com/pthom/northwind_psql

Configurar o PostgreSQL 17 via Docker, com a porta
55432 no host redirecionada para 5432 no container.

Em um ambiente novo, com o container db em execucao,
executar a partir da raiz deste projeto:

```powershell
docker cp .\sql\00_banco.sql db:/tmp/00_banco.sql
docker cp .\sql\01_bronze.sql db:/tmp/01_bronze.sql
docker exec db psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f /tmp/00_banco.sql
docker exec db psql -U postgres -d northwind_dw -v ON_ERROR_STOP=1 -f /tmp/01_bronze.sql
```

Esses scripts sao destinados a um ambiente novo,
sem o banco northwind_dw previamente criado.

### Apache Hop

Configurar a pasta hop como diretorio do projeto.

Utilizar os arquivos da pasta hop/config-exemplo
como referencia para criar as conexoes postgres_origem
e postgres_destino, informando as credenciais locais.

Executar bronze_controle.hpl, que chama o pipeline
bronze_ingestao.hpl.

### dbt

Utilizar northwind_dbt/profiles.example.yml como
modelo para configurar o profiles.yml em ~/.dbt.

Definir a variavel de ambiente DBT_POSTGRES_PASSWORD
com a senha local do PostgreSQL.

### Seguranca

As credenciais reais, ambientes virtuais, logs
e artefatos temporarios nao fazem parte da entrega
versionada.

A execucao completa foi validada no ambiente local.
A reproducao em outro ambiente ainda deve ser testada.

