-- migrate:up
CREATE TABLE users(
  id                uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email             text NOT NULL,
  display_name      text NOT NULL CHECK (length(display_name) BETWEEN 2 AND 60)
)

-- migrate:down

