-- PL/SQL = Linguagem procedural baseada em SQL
-- Foi criada pela oracle Corporation em 1991
-- Isto é um bloco anônimo de PL/SQL
-- É composto de BEGIN / END; ou DELCARE / BEGIN / END;

declare
    v_raio NUMBER(1) := 2;
    c_pi NUMBER(5,4) := 3.1415;
    v_comprimento NUMBER := 0.0;
begin
    -- aqui colocamos a lǵoica do programa pl/sql
    v_comprimento := 2 * c_pi * v_raio;
end;

-- Convenção de nomeações oracle:
-- v_nome_da_variavel (nome da variavel começa com v)
-- c_nome_da_constante (nome da constante começa com c)
-- p_nome_do_parametro (nome do parametro começa com p, em funções procedures e etc)

-- PODEMOS TER UM BLOCO ANONIMO DE CODIGO QUE NAO TENHA DECLARE

begin
    DBMS_OUTPUT.put_line('Bom dia');
end;

-- DBMS = Database Management System
-- É o gerenciador de funcionamento do SGDB
-- Esse gerenciador tem várias funcionalidades, uma delas é o painel de saída de dados (LOG)
-- para que usamos isso? para colocar informações importantes de registro de saída
-- esté é um log temporário não persistente, apenas para a sessão de conexão 

-- Exercício 1:
-- Faça um bloco anônimo que declare seu nome e sobrenome em constantes por enquanto variáveis
-- concatene elas e coloque o resultado em uma terceira variavel chamada nome completo e imprima
-- no painel de saída o nome completo 

declare 
    c_nome CHAR(5) := 'Pedro';
    c_sobrenome CHAR(20) := 'Soler';
    v_nome_completo CHAR(11);
begin
    -- operador || - concatenação (pipeline)
    v_nome_completo := c_nome || ' ' || c_sobrenome;
    DBMS_OUTPUT.put_line(v_nome_completo);
end;

-- Analise o programa:

DECLARE
    -- usamos tamanho fixo no CPF e CNPJ porque nunca muda
    v_cpf CHAR(14) := '123.456.789-00';
    v_cnpj CHAR(18) := '12.345.678/0001-00';
begin
    dbms_output.put_line('CPF: ' || v_cpf);
    dbms_output.put_line('CNPJ: ' || v_cnpj); 
end;

-- Exercício 2:
-- Conhecer os tipos de dados do oracle e criar uma lista de exemplos de dados e qual tipo usar

-- Exercício 3:
-- Faça um programa que fixe um número inteiro de 0 a 999, cheque se este número é par ou ímpar usando
-- PL/SQL, se o número for PAR, imprimir: 'PAR', caso contrário imprimir: 'IMPAR', usar (IF THEN ELSE)

declare 
    v_numero NUMBER(3);
begin
    v_numero := 999;
    IF v_numero < 0 OR v_numero > 999 THEN
        DBMS_OUTPUT.put_line('Número fora do intervalo permitido (0 a 999)');
    ELSE 
        IF MOD(v_numero, 2) = 0 THEN
            DBMS_OUTPUT.put_line('PAR');
        ELSE
            DBMS_OUTPUT.put_line('IMPAR');
        END IF;
    END IF;
end;    