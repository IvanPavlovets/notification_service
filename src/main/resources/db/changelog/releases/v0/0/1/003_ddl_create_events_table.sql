create table if not exists events (
    id SERIAL PRIMARY KEY,
    message TEXT NOT NULL,
    event_time TIMESTAMP NOT NULL
);

CREATE INDEX idx_events_time ON events(event_time);

COMMENT ON TABLE events IS 'Таблица событий для оповещения';
COMMENT ON COLUMN events.message IS 'Текст сообщения о событии';
COMMENT ON COLUMN events.event_time IS 'Дата и время возникновения события';