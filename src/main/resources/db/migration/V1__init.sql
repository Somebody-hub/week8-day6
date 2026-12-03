CREATE TABLE tasks
(
    id              BIGSERIAL PRIMARY KEY,
    title           VARCHAR(100) NOT NULL,
    description     VARCHAR(500),
    task_priority   INT NOT NULL,
    task_status     VARCHAR(30)  NOT NULL DEFAULT 'NEW',
    created_at      TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE task_tags
(
    task_id BIGINT      NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    tag     VARCHAR(30) NOT NULL,
    CONSTRAINT uq_task_tags UNIQUE (task_id, tag)
);

CREATE INDEX idx_tasks_status ON tasks (task_status);
CREATE INDEX idx_tasks_priority_id ON tasks (task_priority);

