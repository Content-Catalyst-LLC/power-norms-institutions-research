-- Example records for institutional anthropology research workflows.
-- All examples are synthetic teaching records.

INSERT INTO source (
    source_id,
    title,
    creator,
    year,
    source_type,
    publication_or_context,
    citation,
    ethical_status
) VALUES
('SRC_SYNTH_001', 'Synthetic Institutional Teaching Dataset', 'Content Catalyst LLC', '2026', 'synthetic_teaching_corpus', 'Article teaching example', 'Synthetic teaching dataset created for repository demonstration.', 'synthetic');

INSERT INTO institution (
    institution_id,
    institution_label,
    institution_type,
    location_note,
    source_id,
    synthetic_flag,
    ethical_note
) VALUES
('INST001', 'Synthetic Workplace', 'workplace', 'No real location; teaching example', 'SRC_SYNTH_001', 'synthetic', 'Synthetic institution only.');

INSERT INTO role_record (
    role_id,
    institution_id,
    role_label,
    formal_authority_note,
    informal_authority_note,
    sensitivity_flag
) VALUES
('ROLE001', 'INST001', 'Synthetic Senior Staff Role', 'Formal supervisory authority', 'Informal authority through reputation and gatekeeping', 'none');

INSERT INTO norm_record (
    norm_id,
    institution_id,
    norm_label,
    formal_or_informal,
    norm_description,
    expected_behavior,
    sanction_type,
    legitimacy_note,
    sensitivity_flag
) VALUES
('N001', 'INST001', 'Defer to senior staff', 'informal', 'Junior participants are expected to defer publicly to senior staff.', 'Avoid public disagreement.', 'informal_reputation_loss', 'Framed as professionalism and respect.', 'none');

INSERT INTO rule_practice_gap (
    norm_id,
    formal_rule,
    observed_practice,
    gap_description,
    interpretation_note,
    sensitivity_flag
) VALUES
('N001', 'Promotion based on documented criteria', 'Informal sponsorship affects visibility', 'Formal criteria coexist with informal gatekeeping.', 'Synthetic example for rule-practice gap analysis.', 'none');
