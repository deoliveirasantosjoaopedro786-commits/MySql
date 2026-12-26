select curdate() as data_atual,
curdate() - interval 7 day as 7diasMais,
curdate() + interval 7 day as 7diasMenos,
dayofweek(curdate()) as dia_semana,
monthname(curdate()) as nome_mes,
year(curdate()) as ano,
quarter(curdate()) as trimestre_atual,
date_format(curdate(), '%d/%m/%y')as data_brasil;