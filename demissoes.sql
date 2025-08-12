 -- Limpeza dos Dados
 
 SELECT *
FROM layoffs;

-- 1. Remover Duplicados
-- 2. Padronizar os dados
-- 3. Valores Nulos e em Branco
-- 4. Remover colunas


-- 1. Remover Duplicados
CREATE TABLE 	demissoes
LIKE layoffs;

SELECT * 
FROM demissoes;

INSERT demissoes
SELECT * 
FROM layoffs;

SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, 'date') as row_num
FROM demissoes;

WITH duplicate_cte as (
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY company,location, industry, total_laid_off, percentage_laid_off, 'date', stage, country, funds_raised_millions) as row_num
FROM demissoes
)
SELECT *
FROM duplicate_cte
WHERE row_num>1;

SELECT * 
FROM demissoes
WHERE company = 'Casper';



ALTER TABLE demissoes
CHANGE COLUMN company compania TEXT,
CHANGE COLUMN location localizacao TEXT,
CHANGE COLUMN total_laid_off total_demissoes INT DEFAULT NULL,
CHANGE COLUMN percentage_laid_off percentual_demissoes TEXT,
CHANGE COLUMN `date` `date` TEXT,
CHANGE COLUMN stage estagio TEXT,
CHANGE COLUMN country pais TEXT,
CHANGE COLUMN funds_raised_millions fundos_levantados_milloes INT DEFAULT NULL;

ALTER TABLE demissoes
CHANGE COLUMN industry industria TEXT;

SELECT * 
FROM demissoes;

WITH duplicate_cte AS (
    SELECT *, 
           ROW_NUMBER() OVER(
               PARTITION BY compania, localizacao, industria, total_demissoes, 
                            percentual_demissoes, date, estagio, pais, 
                            fundos_levantados_milloes) AS row_num
    FROM demissoes
)
DELETE FROM demissoes
WHERE EXISTS (
    SELECT 1
    FROM duplicate_cte
    WHERE row_num > 1
    AND demissoes.compania = duplicate_cte.compania
    
);


SELECT *
FROM demissoes;


-- Padronizar os dados

SELECT compania, TRIM(compania) 
FROM demissoes;

UPDATE demissoes
SET compania = TRIM(compania); 

SELECT *
FROM demissoes
WHERE industria LIKE 'Crypto%';

UPDATE demissoes
SET industria = 'Crypto'
WHERE industria  LIKE 'Crypto%';

SELECT DISTINCT localizacao
FROM demissoes
ORDER BY 1;

UPDATE demissoes
SET localizacao = 'Florianopolis'
WHERE localizacao  LIKE 'Florian%';

UPDATE demissoes
SET localizacao = 'Dusseldorf'
WHERE localizacao  LIKE '%sseldorf';

UPDATE demissoes
SET localizacao = 'Malmo'
WHERE localizacao  LIKE 'Malm%';

SELECT DISTINCT pais, TRIM(TRAILING '.' FROM pais)
FROM demissoes
ORDER BY 1;

UPDATE demissoes
SET pais = TRIM(TRAILING '.' FROM pais)
WHERE pais LIKE 'United States%';

SELECT `date`
FROM demissoes;

UPDATE demissoes
SET  `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE demissoes
MODIFY COLUMN `date` DATE;

SELECT *
FROM demissoes;


-- Valores Nulos e em Branco --

SELECT *
FROM demissoes
WHERE total_demissoes IS NULL
AND percentual_demissoes IS NULL;

UPDATE demissoes
SET industria = NULL
WHERE industria = '';

SELECT *
FROM demissoes
WHERE  industria IS NULL
OR industria = '';

SELECT *
FROM demissoes
WHERE compania = 'Airbnb';

SELECT *
FROM demissoes t1
JOIN demissoes t2
	ON t1.compania = t2.compania
    AND t1.localizacao = t2.localizacao
WHERE (t1.industria IS NULL OR t1.industria = '')
AND t2.industria IS NOT NULL;

UPDATE demissoes t1
JOIN demissoes t2
	ON t1.compania = t2.compania
SET t1.industria = t2.industria
WHERE t1.industria IS NULL
AND t2.industria IS NOT NULL;

SELECT *
FROM demissoes
WHERE total_demissoes IS NULL
AND percentual_demissoes IS NULL;

DELETE
FROM demissoes
WHERE total_demissoes IS NULL
AND percentual_demissoes IS NULL;

SELECT *
FROM demissoes;


