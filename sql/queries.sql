-- Scholarship System: representative read-only queries
-- Replace :student_id and :application_id with an integer in TablePlus before running.

-- 1. Active scholarship catalogue with donor information.
SELECT
    s.id AS scholarship_id,
    s.title,
    s.amount,
    s.deadline,
    d.name AS donor_name,
    d.donor_type
FROM public.scholarships AS s
JOIN public.donors AS d ON d.id = s.donor_id
WHERE s.is_active = TRUE
ORDER BY s.deadline NULLS LAST, s.title;

-- 2. Scholarships a particular student may be eligible for.
-- A NULL minimum GPA or required major means that criterion is unrestricted.
SELECT
    s.id AS scholarship_id,
    s.title,
    s.amount,
    ec.min_gpa,
    ec.required_major,
    ec.need_based
FROM public.students AS st
JOIN public.eligibility_criteria AS ec
  ON (ec.min_gpa IS NULL OR st.gpa >= ec.min_gpa)
 AND (ec.required_major IS NULL OR st.major = ec.required_major)
JOIN public.scholarships AS s ON s.id = ec.scholarship_id
WHERE st.id = :student_id
  AND s.is_active = TRUE
ORDER BY s.deadline NULLS LAST, s.title;

-- 3. Application register with student and scholarship context.
SELECT
    a.id AS application_id,
    st.student_code,
    st.first_name || ' ' || st.last_name AS student_name,
    s.title AS scholarship_title,
    a.status,
    a.date_applied,
    a.date_reviewed
FROM public.applications AS a
JOIN public.students AS st ON st.id = a.student_id
JOIN public.scholarships AS s ON s.id = a.scholarship_id
ORDER BY a.date_applied DESC;

-- 4. Application metrics per scholarship, including scholarships without applications.
SELECT
    s.id AS scholarship_id,
    s.title,
    COUNT(a.id) AS total_applications,
    COUNT(*) FILTER (WHERE a.status = 'pending') AS pending_applications,
    COUNT(*) FILTER (WHERE a.status = 'approved') AS approved_applications,
    COUNT(*) FILTER (WHERE a.status = 'rejected') AS rejected_applications
FROM public.scholarships AS s
LEFT JOIN public.applications AS a ON a.scholarship_id = s.id
GROUP BY s.id, s.title
ORDER BY total_applications DESC, s.title;

-- 5. Award and disbursement register.
SELECT
    aw.id AS award_id,
    aw.amount AS award_amount,
    aw.payment_status,
    aw.disbursement_date,
    s.title AS scholarship_title,
    st.student_code,
    st.first_name || ' ' || st.last_name AS student_name
FROM public.awards AS aw
JOIN public.applications AS a ON a.id = aw.application_id
JOIN public.scholarships AS s ON s.id = a.scholarship_id
JOIN public.students AS st ON st.id = a.student_id
ORDER BY aw.award_date DESC;

-- 6. Find active scholarships with no submitted applications.
SELECT
    s.id,
    s.title,
    s.deadline,
    d.name AS donor_name
FROM public.scholarships AS s
JOIN public.donors AS d ON d.id = s.donor_id
LEFT JOIN public.applications AS a ON a.scholarship_id = s.id
WHERE s.is_active = TRUE
GROUP BY s.id, s.title, s.deadline, d.name
HAVING COUNT(a.id) = 0
ORDER BY s.deadline NULLS LAST, s.title;

-- 7. Student application summary using a CTE.
WITH application_summary AS (
    SELECT
        a.student_id,
        COUNT(*) AS application_count,
        COUNT(*) FILTER (WHERE a.status = 'approved') AS approved_count,
        COUNT(*) FILTER (WHERE a.status = 'pending') AS pending_count
    FROM public.applications AS a
    GROUP BY a.student_id
)
SELECT
    st.id AS student_id,
    st.student_code,
    st.first_name || ' ' || st.last_name AS student_name,
    COALESCE(su.application_count, 0) AS application_count,
    COALESCE(su.approved_count, 0) AS approved_count,
    COALESCE(su.pending_count, 0) AS pending_count
FROM public.students AS st
LEFT JOIN application_summary AS su ON su.student_id = st.id
ORDER BY application_count DESC, st.student_code;

-- 8. Application documents for a selected application.
SELECT
    ad.id AS document_id,
    ad.document_type,
    ad.is_required,
    ad.upload_date,
    ad.file_path
FROM public.application_documents AS ad
WHERE ad.application_id = :application_id
ORDER BY ad.is_required DESC, ad.upload_date DESC NULLS LAST;
