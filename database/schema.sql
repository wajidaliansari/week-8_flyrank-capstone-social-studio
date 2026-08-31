-- Posts table
CREATE TABLE posts (
  id UUID PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  content TEXT NOT NULL,
  source_url VARCHAR(255),
  created_at TIMESTAMP DEFAULT NOW()
);

-- Variants table
CREATE TABLE variants (
  id UUID PRIMARY KEY,
  post_id UUID NOT NULL REFERENCES posts(id),
  platform VARCHAR(50) NOT NULL,
  content TEXT NOT NULL,
  status VARCHAR(20) DEFAULT 'draft',
  created_at TIMESTAMP DEFAULT NOW()
);

-- Schedule table
CREATE TABLE publish_schedule (
  id UUID PRIMARY KEY,
  variant_id UUID NOT NULL REFERENCES variants(id),
  scheduled_for TIMESTAMP NOT NULL,
  status VARCHAR(20) DEFAULT 'scheduled'
);

-- History table
CREATE TABLE publish_history (
  id UUID PRIMARY KEY,
  variant_id UUID NOT NULL,
  idempotency_key VARCHAR(255) UNIQUE,
  success BOOLEAN,
  published_at TIMESTAMP
);