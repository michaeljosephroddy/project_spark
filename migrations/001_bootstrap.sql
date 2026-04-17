CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE users (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    first_name          TEXT,
    last_name           TEXT,
    email               TEXT UNIQUE NOT NULL,
    password_hash       TEXT NOT NULL DEFAULT '',
    avatar_url          TEXT,
    avatar_url_blurred  TEXT,
    city                TEXT,
    country             TEXT,
    sober_since         DATE,
    lat                 DOUBLE PRECISION,
    lng                 DOUBLE PRECISION,
    interest_vec        FLOAT8[],
    discovery_radius_km INTEGER NOT NULL DEFAULT 50,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE interests (
    id   UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE user_interests (
    user_id     UUID REFERENCES users(id) ON DELETE CASCADE,
    interest_id UUID REFERENCES interests(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, interest_id)
);

CREATE TABLE likes (
    liker_id   UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    liked_id   UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (liker_id, liked_id)
);

CREATE INDEX idx_likes_liked_id ON likes(liked_id);

CREATE TABLE dismissed_users (
    user_id      UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    dismissed_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, dismissed_id)
);

CREATE INDEX dismissed_users_user_id_idx ON dismissed_users(user_id);

CREATE TABLE connections (
    id           UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    requester_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    addressee_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status       TEXT NOT NULL CHECK (status IN ('pending', 'accepted', 'declined')) DEFAULT 'pending',
    type         TEXT NOT NULL DEFAULT 'MATCH' CHECK (type IN ('MATCH')),
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX connections_pair_unique ON connections (requester_id, addressee_id);

CREATE TABLE conversations (
    id         UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    is_group   BOOLEAN NOT NULL DEFAULT FALSE,
    name       TEXT,
    status     TEXT NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE conversation_members (
    conversation_id UUID REFERENCES conversations(id) ON DELETE CASCADE,
    user_id         UUID REFERENCES users(id) ON DELETE CASCADE,
    role            TEXT NOT NULL DEFAULT 'member',
    joined_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (conversation_id, user_id)
);

CREATE TABLE messages (
    id              UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    conversation_id UUID REFERENCES conversations(id) ON DELETE CASCADE,
    sender_id       UUID REFERENCES users(id) ON DELETE CASCADE,
    body            TEXT,
    sent_at         TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_messages_conversation_id ON messages(conversation_id);
CREATE INDEX idx_messages_sent_at ON messages(sent_at);

-- Seed interests
INSERT INTO interests (name) VALUES
  ('Running'), ('Coffee'), ('Hiking'), ('Music'), ('Travel'),
  ('Mindfulness'), ('Yoga'), ('Cycling'), ('Reading'), ('Film'),
  ('Cooking'), ('Photography'), ('Gaming'), ('Art'), ('Volunteering')
ON CONFLICT DO NOTHING;
