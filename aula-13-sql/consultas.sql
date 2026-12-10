-- AULA 13 — SQL ORACLE HR
-- 20 consultas de prática para o schema Oracle HR padrão.
-- Observação: arquivo de apoio; não substitui os enunciados oficiais do SQL Lab.

-- 1. Listar todos os funcionários
SELECT * FROM employees;

-- 2. Nome, sobrenome e salário
SELECT first_name, last_name, salary
FROM employees;

-- 3. Salário acima de 10000
SELECT first_name, last_name, salary
FROM employees
WHERE salary > 10000;

-- 4. Funcionários do departamento 50
SELECT employee_id, first_name, last_name, department_id
FROM employees
WHERE department_id = 50;

-- 5. Contratados a partir de 01/01/2005
SELECT first_name, last_name, hire_date
FROM employees
WHERE hire_date >= DATE '2005-01-01';

-- 6. Primeiro nome começando com A
SELECT first_name, last_name
FROM employees
WHERE first_name LIKE 'A%';

-- 7. Salário entre 5000 e 10000
SELECT first_name, last_name, salary
FROM employees
WHERE salary BETWEEN 5000 AND 10000;

-- 8. Códigos de cargo sem repetição
SELECT DISTINCT job_id
FROM employees;

-- 9. Funcionários ordenados por salário decrescente
SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC;

-- 10. Nome completo e salário anual
SELECT first_name || ' ' || last_name AS nome_completo,
       salary * 12 AS salario_anual
FROM employees;

-- 11. Total de funcionários
SELECT COUNT(*) AS total_funcionarios
FROM employees;

-- 12. Menor, maior e média salarial
SELECT MIN(salary) AS menor_salario,
       MAX(salary) AS maior_salario,
       AVG(salary) AS salario_medio
FROM employees;

-- 13. Média salarial por departamento
SELECT department_id, AVG(salary) AS salario_medio
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- 14. Departamentos com mais de cinco funcionários
SELECT department_id, COUNT(*) AS total_funcionarios
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5;

-- 15. Funcionários e departamentos
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- 16. Funcionários e títulos dos cargos
SELECT e.first_name, e.last_name, j.job_title
FROM employees e
JOIN jobs j ON e.job_id = j.job_id;

-- 17. Departamentos e cidades
SELECT d.department_name, l.city
FROM departments d
JOIN locations l ON d.location_id = l.location_id;

-- 18. Salário acima da média geral
SELECT first_name, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 19. Funcionários sem departamento
SELECT employee_id, first_name, last_name
FROM employees
WHERE department_id IS NULL;

-- 20. Funcionários e respectivos gerentes
SELECT e.first_name || ' ' || e.last_name AS funcionario,
       m.first_name || ' ' || m.last_name AS gerente
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id
ORDER BY funcionario;
