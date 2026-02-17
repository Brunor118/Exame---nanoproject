create extension if not exists "uuid-ossp";

create table receitas(
 id uuid primary key default uuid_generate_v4(),
 nome text,
 categoria text,
 imagem_url text
);

insert into receitas(nome,categoria,imagem_url) values
('Bolo Chocolate','Sobremesa',''),
('Massa Carbonara','Massa',''),
('Salada Atum','Saudável','');
