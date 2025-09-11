create table if not exists notification_periods (
  id           SERIAL       PRIMARY KEY,
  user_id      BIGINT       NOT NULL,
  day_of_week  VARCHAR(20)  NOT NULL CHECK (day_of_week IN (
  'MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY'
      )),
  start_time   TIME         NOT NULL,
  end_time     TIME         NOT NULL,

  CONSTRAINT fk_notification_periods_user
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

  CONSTRAINT chk_notification_periods_time
      CHECK (end_time > start_time)
);

CREATE INDEX idx_notification_periods_day ON notification_periods(day_of_week);
CREATE INDEX idx_notification_periods_user ON notification_periods(user_id);


COMMENT ON TABLE notification_periods IS 'Таблица периодов информирования пользователей';
COMMENT ON COLUMN notification_periods.user_id IS 'Ссылка на пользователя';
COMMENT ON COLUMN notification_periods.day_of_week IS 'День недели для оповещения';
COMMENT ON COLUMN notification_periods.start_time IS 'Время начала периода оповещения';
COMMENT ON COLUMN notification_periods.end_time IS 'Время окончания периода оповещения';