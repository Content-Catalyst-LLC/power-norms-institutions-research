-- Power, Norms, and Institutions Research Schema
-- For synthetic teaching data, source metadata, institutions, norms, sanctions, rule-practice gaps, and interpretive memos.

CREATE TABLE IF NOT EXISTS source (
    source_id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    creator TEXT,
    year TEXT,
    source_type TEXT NOT NULL,
    publication_or_context TEXT,
    url TEXT,
    citation TEXT,
    access_notes TEXT,
    ethical_status TEXT DEFAULT 'public_or_synthetic'
);

CREATE TABLE IF NOT EXISTS institution (
    institution_id TEXT PRIMARY KEY,
    institution_label TEXT NOT NULL,
    institution_type TEXT,
    location_note TEXT,
    source_id TEXT,
    synthetic_flag TEXT DEFAULT 'synthetic',
    ethical_note TEXT,
    FOREIGN KEY (source_id) REFERENCES source(source_id)
);

CREATE TABLE IF NOT EXISTS role_record (
    role_id TEXT PRIMARY KEY,
    institution_id TEXT NOT NULL,
    role_label TEXT NOT NULL,
    formal_authority_note TEXT,
    informal_authority_note TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (institution_id) REFERENCES institution(institution_id)
);

CREATE TABLE IF NOT EXISTS norm_record (
    norm_id TEXT PRIMARY KEY,
    institution_id TEXT NOT NULL,
    norm_label TEXT NOT NULL,
    formal_or_informal TEXT NOT NULL,
    norm_description TEXT,
    expected_behavior TEXT,
    sanction_type TEXT,
    legitimacy_note TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (institution_id) REFERENCES institution(institution_id)
);

CREATE TABLE IF NOT EXISTS rule_practice_gap (
    gap_id INTEGER PRIMARY KEY AUTOINCREMENT,
    norm_id TEXT NOT NULL,
    formal_rule TEXT,
    observed_practice TEXT,
    gap_description TEXT,
    interpretation_note TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (norm_id) REFERENCES norm_record(norm_id)
);

CREATE TABLE IF NOT EXISTS interpretive_memo (
    memo_id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_id TEXT,
    institution_id TEXT,
    memo_title TEXT NOT NULL,
    memo_text TEXT NOT NULL,
    ethical_note TEXT,
    related_article_slug TEXT,
    created_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (source_id) REFERENCES source(source_id),
    FOREIGN KEY (institution_id) REFERENCES institution(institution_id)
);
