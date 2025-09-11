create table if not exists users (
    id           SERIAL        PRIMARY KEY,
    first_name   VARCHAR(100)  NOT NULL,
    last_name    VARCHAR(100)  NOT NULL,
    middle_name  VARCHAR(100)
);

COMMENT ON TABLE users IS 'Таблица пользователей системы оповещений';
COMMENT ON COLUMN users.first_name IS 'Имя пользователя';
COMMENT ON COLUMN users.last_name IS 'Фамилия пользователя';
COMMENT ON COLUMN users.middle_name IS 'Отчество пользователя';