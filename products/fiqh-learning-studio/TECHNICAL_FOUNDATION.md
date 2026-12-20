# Technical Foundation — AI Fiqh Learning Studio

This is a proposal for implementation after the user selects a visual direction. It is not a deployed architecture.

## 1. Repository context

The parent repository, `Sumaiyah27/knovate-platform`, currently contains an existing static HTML/CSS/JavaScript learning community with Supabase and Vercel configuration.

Do not replace the current root application or modify existing authentication, database schema, and routes as part of this feature without a separate review.

Recommended isolation for implementation:
- `apps/fiqh-learning-studio/` for a dedicated app if a separate Next.js app is chosen; or
- a clearly isolated product module if the existing KNOVATE architecture is retained.

Select the approach after reviewing the existing project and choosing the visual direction.

## 2. Suggested stack

- Frontend: Next.js with TypeScript.
- Styling: Tailwind CSS and accessible component primitives.
- Arabic layout: explicit RTL support and tested Arabic font stack.
- Authentication and relational data: Supabase Auth and Postgres, subject to review of existing project policies.
- File storage: private Supabase Storage bucket for the original PDF and learner documents.
- AI: provider-agnostic server-side model adapter.
- Retrieval: embeddings plus Postgres/pgvector (or an equivalent managed vector index).
- Hosting: Vercel.
- Source control: GitHub.

The stack is a recommendation, not a locked requirement. Check current service pricing, quotas, data residency, and free-tier conditions before deployment.

## 3. High-level system flow

1. Upload the original PDF to a private storage bucket.
2. Extract text, page images, headings, lesson structure, and tables.
3. Human-review extraction for Arabic, footnotes, and comparative tables.
4. Split content into source-addressable chunks.
5. Store chunk text and metadata in Postgres; store embeddings for semantic retrieval.
6. User asks a question in the tutor.
7. Server retrieves relevant chunks, applies the selected answer mode, and calls the model.
8. Model response includes citations tied to retrieved chunk IDs.
9. Server validates that every citation refers to a real retrieved source.
10. Store user notes, generated study aids, quiz attempts, and progress separately from source data.

## 4. Important data entities

### Course and source
- courses
- lessons
- source_documents
- source_pages
- source_chunks
- source_tables
- source_references

### Learning activity
- learner_profiles
- lesson_progress
- bookmarks
- highlights
- notes
- mind_maps
- mind_map_nodes
- flashcards
- review_schedule
- quiz_sets
- quiz_questions
- quiz_attempts
- answer_feedback

### Research and planning
- research_projects
- research_sources
- research_notes
- citations
- study_plans
- study_tasks
- mastery_snapshots

### AI traceability
- tutor_conversations
- tutor_messages
- retrieved_source_links
- generated_artifacts
- generation_feedback

Use user ownership and row-level security for private learner data. Define explicit policies before making any table accessible from the browser.

## 5. Suggested source metadata

Every source chunk should retain:
- source_document_id
- course_id
- lesson_id
- PDF page index (1-based)
- printed page label (nullable)
- section heading path
- content type (paragraph, definition, evidence, table, footnote, summary)
- extraction method
- extraction confidence
- original text
- optional normalised search text
- embedding model and version

Do not discard the original extracted text when normalising Arabic for search.

## 6. AI response contract

A tutor response should be represented as structured data containing:
- answer_text
- answer_mode (course / explain / external / research)
- citations[] (source_chunk_id, lesson_id, PDF pages, excerpt)
- uncertainty_or_coverage_note
- generated_follow_up_questions[]

The server must reject fabricated or unresolved citation IDs. A citation is valid only when it maps to an actual stored source chunk retrieved for that response.

## 7. Security and cost controls

- Never expose model API keys or Supabase service-role credentials in frontend JavaScript.
- Use server-side API routes or server actions for model calls.
- Restrict PDF access with authenticated sessions and short-lived signed URLs.
- Apply per-user and per-operation usage limits.
- Track token usage and set a budget alert before opening the AI tutor widely.
- Avoid sending the entire PDF to the model for every question; retrieve only relevant passages.
- Cache stable generated artefacts where appropriate.
- Include a deletion/export policy for learner notes and data.
- Do not make the course document public unless redistribution permission has been confirmed.

## 8. Quality assurance

- Test Arabic extraction on every lesson.
- Visually verify comparative tables and complex pages.
- Test page citation accuracy.
- Test source-not-found behaviour.
- Test unsupported questions and conflicting external sources.
- Test RTL on desktop and mobile.
- Test keyboard navigation and contrast.
- Test row-level security using multiple learner accounts.
- Keep AI-generated content marked as generated until reviewed.
