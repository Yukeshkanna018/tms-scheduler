-- 1. Members Table
CREATE TABLE members (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    roll_no TEXT UNIQUE,
    name TEXT,
    attendance_order INTEGER,
    photo_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Schedule Table
CREATE TABLE schedule (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    date DATE,
    role_id TEXT,
    original_member_id BIGINT REFERENCES members(id),
    current_member_id BIGINT REFERENCES members(id),
    status TEXT DEFAULT 'scheduled',
    is_substitution BOOLEAN DEFAULT FALSE,
    replaced_by_id BIGINT REFERENCES members(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Daily Icebreaker Table
CREATE TABLE daily_icebreaker (
    date DATE PRIMARY KEY,
    game_name TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Icebreaker Bank Table
CREATE TABLE icebreaker_bank (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. Holidays Table
CREATE TABLE holidays (
    date DATE PRIMARY KEY,
    reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. Announcements Table
CREATE TABLE announcements (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    title TEXT,
    content TEXT,
    date DATE,
    type TEXT DEFAULT 'info',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. Queries Table
CREATE TABLE queries (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT,
    roll_no TEXT,
    message TEXT,
    date DATE,
    status TEXT DEFAULT 'pending',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 8. Schedule History Table
CREATE TABLE schedule_history (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    operation_type TEXT,
    original_schedule JSONB,
    original_icebreakers JSONB,
    holiday_date DATE,
    timestamp TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS (Row Level Security) - Optional but recommended. 
-- For now, let's keep it simple and suggest the user to enable it later.
-- To allow public read/write (for development):
ALTER TABLE members ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedule ENABLE ROW LEVEL SECURITY;
ALTER TABLE daily_icebreaker ENABLE ROW LEVEL SECURITY;
ALTER TABLE icebreaker_bank ENABLE ROW LEVEL SECURITY;
ALTER TABLE holidays ENABLE ROW LEVEL SECURITY;
ALTER TABLE announcements ENABLE ROW LEVEL SECURITY;
ALTER TABLE queries ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedule_history ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public read-write for ease of setup" ON members FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON schedule FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON daily_icebreaker FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON icebreaker_bank FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON holidays FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON announcements FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON queries FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow public read-write for ease of setup" ON schedule_history FOR ALL USING (true) WITH CHECK (true);
