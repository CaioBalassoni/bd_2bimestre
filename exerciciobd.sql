create database if not exists dbEmpresa
character set utf8mb4
collate utf8mb4_general_ci;
use dbEmpresa;

create table if not exists Cliente(
id int auto_increment primary key,
nome varchar(50) not null,
email varchar(50) unique,
state varchar(50) default "Ativo",
cadastro datetime default current_timestamp
) engine = InnoDB;

create table if not exists Produto(
id int primary key auto_increment,
nome varchar(50) not null,
preco decimal(10,2) check (preco > 0),
estoque int default 0, 
cadastro_data datetime default current_timestamp
) engine = InnoDB;

-- 1. Decimal
-- 2. Float pode causar erros de arredondamento.
-- 3. Por conta do arredondamento ele pode causar problemas em sistemas financeiros.
-- 4. O valor fica nulo.
-- 5. Não, pois o SQL já tem um valor padrão.

create table if not exists Categoria(
id int primary key,
nome varchar(50) unique
) engine = InnoDB;

-- 6. int pois o ID é um valor numérico e o nome recebe caracteres
-- 7. para não ocorrer erros de repetição de categórias.
-- 8. as categorias poderiam ser repetidas e isso causaria confusão e possíveis erros no sistema.
-- 9. a tabela não teria um identificador e isso também poderia levar a erros no sistema.

alter table Produto add constraint produto_fk foreign key (id) references Categoria (id) on delete restrict; 
-- 10. Restrict por impedir que a tabela seja apagada enquanto ainda existirem produtos referenciando ela.
-- 11. Quando é necessário excluir uma tabela junto com todas as outras tabelas referenciando ela.
-- 12. Quando se quer bloquear a exclusão de uma tabela enquanto houverem dados referenciando ela.
-- 13. Haverão referências nulas na tabela.
-- 14. Regra no banco é restringida pelo próprio sql, enquanto na aplicação é o programador quem a decide.

create table if not exists Pedido(
id_pedido int primary key auto_increment,
id_cliente int not null, constraint foreign key (id_cliente) references Cliente (id) on delete cascade, 
data_pedido datetime default current_timestamp, 
valor decimal(8,2) check (valor > 0)
) engine = InnoDB;
 
create table if not exists Pedido_Cliente(
id_item int primary key auto_increment,
id_pedido_cliente int not null, constraint foreign key (id_pedido_cliente) references Pedido (id_pedido) on delete cascade,
id_produto int not null, constraint foreign key (id_produto) references Produto (id) on delete restrict,
quantidade int check (quantidade > 0),
preco decimal(8,2)
) engine= InnoDB;

insert into Cliente (nome, email)
values ('Enildao', 'Enildaogame@123.com'), ('Enildinho', 'Enildinhogame@123.com'), ('Nivia', 'NIviaogame@123.com');

insert into Pedido (id_cliente, valor)
values (1, 50);

insert into Pedido (id_cliente, valor)
values (6, 50);
 