use etec;

-- insert disciplinas
insert into disciplina(nome, carga_horaria) value ("Banco de dados", 180);
insert into disciplina(nome, carga_horaria) value ("Design Digital", 140);
insert into disciplina(nome, carga_horaria) value ("Lógica de programação", 230);

insert into curso(nome, modalidade,carga_horaria) value ("Ensino Medio - Sistemas de Informação", "Presencial" ,300);
-- insert professor
insert into professor(nome, cpf, email, telefone, formacao, disciplina_especialidade) 
value("João Pedro de Oliveira Santos", "393.433.598-94", "deoliveirasantosjoaopedro786@gmail.com", "(11) 98532-5242", "Ciencia da Computação", "Lógica de programação");
-- insert turma
insert into turma(nome, ano, periodo) value ("1 Ano – Sistemas de Informação", 2023, "TARDE");
-- select*from professor;
-- select*from disciplina;

select*from professor pro, disciplina d where pro.ID_PROFESSOR = 6 and d.ID_DISCIPLINA > 8;
