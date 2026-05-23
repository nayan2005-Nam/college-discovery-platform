-- Colleges schema (from the guide)
CREATE TABLE colleges (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name          VARCHAR(300) NOT NULL,
  location      VARCHAR(200) NOT NULL,
  city          VARCHAR(100),
  state         VARCHAR(100),
  country       VARCHAR(100) DEFAULT 'India',
  fees_min      INTEGER,
  fees_max      INTEGER,
  rating        DECIMAL(3,1) CHECK (rating BETWEEN 0 AND 5),
  ranking       INTEGER,
  type          VARCHAR(50),
  founded_year  INTEGER,
  description   TEXT,
  website       VARCHAR(500),
  image_url     VARCHAR(500),
  created_at    TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE courses (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  college_id  UUID REFERENCES colleges(id) ON DELETE CASCADE,
  name        VARCHAR(200) NOT NULL,
  duration    VARCHAR(50),
  fees        INTEGER,
  degree      VARCHAR(50),
  seats       INTEGER
);

CREATE TABLE placements (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  college_id      UUID REFERENCES colleges(id) ON DELETE CASCADE,
  year            INTEGER NOT NULL,
  avg_package     DECIMAL(10,2),
  highest_package DECIMAL(10,2),
  placement_pct   DECIMAL(5,2),
  top_recruiters  TEXT[]
);

CREATE TABLE cutoffs (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  college_id  UUID REFERENCES colleges(id) ON DELETE CASCADE,
  exam        VARCHAR(50) NOT NULL,
  category    VARCHAR(50) DEFAULT 'General',
  rank_min    INTEGER,
  rank_max    INTEGER,
  year        INTEGER DEFAULT 2024
);

CREATE TABLE users (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email         VARCHAR(256) UNIQUE NOT NULL,
  password_hash VARCHAR(512) NOT NULL,
  name          VARCHAR(200),
  created_at    TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE saved_colleges (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID REFERENCES users(id) ON DELETE CASCADE,
  college_id  UUID REFERENCES colleges(id) ON DELETE CASCADE,
  saved_at    TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, college_id)
);

CREATE INDEX idx_colleges_location ON colleges(state);
CREATE INDEX idx_colleges_fees ON colleges(fees_min, fees_max);
CREATE INDEX idx_colleges_rating ON colleges(rating DESC);
