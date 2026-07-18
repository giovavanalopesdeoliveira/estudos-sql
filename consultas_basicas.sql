
Exercícios – consultas simples


--O nome, o gênero e a profissão de todos os clientes, ordenado pelo nome em ordem decrescente
	 select nome, genero, profissao from clientes_limpo;

--Os clientes que tenham a letra “R” no nome
	select nome from clientes_limpo where nome like '%r%';

--Os clientes que o nome inicia com a letra “C”
	select nome from clientes_limpo where nome like 'C%';

--Os clientes que o nome termina com a letra “A”
   select nome from clientes_limpo where nome like '%a';  (tem que verificar se está certo isso)

--Os clientes que moram no bairro “Centro”
	select nome,  bairro from clientes_limpo;
	select nome, bairro from clientes limpo where = 'bairro' or bairro = cto or bairro = Ctr.;
	select nome,  bairro from clientes_limpo  where bairro like 'Centro';

--Os clientes que moram em complementos que iniciam com a letra “A”

	select nome,  complemento  from clientes_limpo  where complemento  like 'A%';

--Somente os clientes do sexo feminino
	select nome, genero from clientes_limpo where genero like 'F'

--Os clientes que não informaram o CPF
	select nome, CPF   from clientes_limpo where cpf  is null;

--O nome e a profissão dos clientes, ordenado em ordem crescente pelo nome da profissão
	select nome, profissao  from clientes_limpo order by profissao;

--Os clientes de nacionalidade “Brasileira”

	select nome, nacionalidade from clientes_limpo where nacionalidade like 'Brasil%';


--Os clientes que informaram o número da residência
	select nome, numero  from clientes_limpo where numero  is not null;

--Os clientes que moram em Santa Catarina

	select nome, uf from clientes_limpo where uf like 'SC';


--Os clientes que nasceram entre 01/01/2000 e 01/01/2002
	select nome, data_nascimento from clientes_limpo  where data_nascimento between '2000-01-01' and '2002-01-01';


--O nome do cliente e o logradouro, número, complemento, bairro, município e UF concatenado de todos os clientes

	select  'nome:' || nome || 'logradouro:' ||logradouro ||'numero:' || numero ||'complemento:' ||complemento ||'bairro:' ||bairro ||'municipio:' ||municipio 
||'uf:' ||uf from clientes_limpo; 

/*
  LISTA DE COMANDOS UTILIZADOS:
  - SELECT: Seleciona as colunas que queremos ver.
  - FROM: Indica a tabela de onde vêm os dados.
  - WHERE: Filtra as linhas conforme uma condição.
  - LIKE: Busca padrões de texto (como buscar uma letra específica).
*/