-- Script de inicialização do MySQL
-- Este arquivo é executado automaticamente quando o container é criado

-- Criar usuário adicional se necessário
-- CREATE USER IF NOT EXISTS 'app_user'@'%' IDENTIFIED BY 'app_password';
-- GRANT ALL PRIVILEGES ON *.* TO 'app_user'@'%';

-- Configurações de performance
SET GLOBAL max_connections = 200;
SET GLOBAL innodb_buffer_pool_size = 268435456; -- 256MB

-- Timezone
SET GLOBAL time_zone = '-03:00';

-- Flush privileges
FLUSH PRIVILEGES;
