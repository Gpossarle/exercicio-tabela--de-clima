# Autenticando no mysql: na pasta dp programa mysql.exe - porta 3306  
./mysql.exe -uroot -p 


# Listar banco de dados que temos acesso 
  SHOW DATABASES;
  SHOW SCHEMAS;
# Criar banco de dados 
 CREATE DATABASE IF NOT EXISTS tarefas_t103;
# Selecionar o banco a ser usado 
USE tarefas_t103;
# Descobrir as tabelas existentes
 SHOW TABLES;


# Cria tabela 
CREATE TABLE IF NOT EXISTS tarefas (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  titulo TEXT NOT NULL,
  concluida BOOLEAN DEFAULT false,
  data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_alteracao DATETIME NULL 
);
  
  # Cadastro na tabela 
   INSERT INTO tarefas (titulo) VALUES ( "Criar tabela" );
  INSERT INTO tarefas (titulo) VALUES ( "Segunda tarefa" );
  
  # Busca os dados e entrega para o backend
  SELECT * FROM tarefas;
  SELECT titulo, data_cadastro 
    FROM tarefas 
    ORDER BY id DESC 
      LIMIT 0,1;

  
  #Atualizar dados cadastrados 
  UPDATE tarefas SET titulo = "Criar tarefa"
  WHERE id = "1";
    
  #Apagar
  DELETE FROM tarefas WHERE id = '2';

  #Limpar a tabela 
  TRUNCATE tarefas;