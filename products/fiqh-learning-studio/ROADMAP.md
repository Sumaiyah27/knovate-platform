# Product Roadmap and Acceptance Criteria

## Stage 0 — Product design and source audit

**Status: Current stage**

- [ ] Present three distinct visual directions for dashboard and lesson workspace.
- [ ] User selects or combines a visual direction.
- [ ] Review current KNOVATE repository structure before implementation.
- [ ] Audit PDF extraction quality, Arabic reading order, tables, and page numbering.
- [ ] Confirm private file-storage approach and course-document sharing rights.
- [ ] Agree the MVP scope and deployment cost ceiling.

**Gate:** No UI implementation before visual direction selection.

## Stage 1 — Learning foundation MVP

- [ ] Responsive application shell and Arabic RTL navigation.
- [ ] Course dashboard and all 16 lessons.
- [ ] Private PDF reader with stable page links.
- [ ] Search within course material.
- [ ] Source-grounded AI tutor.
- [ ] Page citations and explicit source-not-found response.
- [ ] Editable notes linked to lessons/pages.
- [ ] Basic reading progress and study tasks.

**Acceptance criteria**
- Learner can open each lesson and the corresponding PDF pages.
- Book-based tutor answers cite verifiable source pages.
- Tutor does not claim the book says something when retrieval finds no support.
- Learner can create, edit, and revisit notes.
- Existing KNOVATE root application remains functional and unchanged.

## Stage 2 — Active learning engine

- [ ] AI-generated mind maps with editable nodes.
- [ ] Flashcards and cloze cards.
- [ ] Spaced-repetition schedule.
- [ ] Lesson-based quizzes.
- [ ] Answer explanations with PDF source citations.
- [ ] Cumulative reviews.
- [ ] Weak-topic detection.

**Acceptance criteria**
- Learner can correct generated cards and questions.
- Review scheduling adapts to recall performance.
- Quiz explanations link to source pages.
- Mastery is based on evidence from learning activity, not just pages opened.

## Stage 3 — Examination preparation

- [ ] Timed and untimed examinations.
- [ ] Multiple question formats.
- [ ] Scenario and application questions.
- [ ] Compare-and-contrast written questions.
- [ ] Rubric-based feedback on written responses.
- [ ] Exam history and targeted revision plans.

**Acceptance criteria**
- Questions match lesson content and selected difficulty.
- Written feedback distinguishes factual accuracy, completeness, and reasoning.
- Generated exams are labelled practice, not official university papers.

## Stage 4 — Comparative fiqh and research

- [ ] Structured fiqh issue workspace.
- [ ] Opinion/evidence comparison tables.
- [ ] Source collection and verification.
- [ ] Research project workspace.
- [ ] Academic Arabic writing feedback.
- [ ] Citation and bibliography tools.
- [ ] Exportable research notes and assignment drafts.

**Acceptance criteria**
- The course's position and external research are visibly distinct.
- References require verified bibliographic metadata.
- The learner can trace claims to sources.
- No fabricated citation is accepted as verified.

## Stage 5 — Expand to further courses

- [ ] Reusable PDF/course ingestion pipeline.
- [ ] Course-specific source policies.
- [ ] Multi-course dashboard.
- [ ] Cross-course study planning.
- [ ] Reusable AI tutor profiles and assessment templates.
- [ ] Optional instructor/cohort features only if later required.

## First learner journey to validate

1. Open فقه العبادات 1.
2. Select lesson 1.
3. Read a section in the PDF viewer.
4. Ask the AI tutor to explain a concept.
5. Open the supporting PDF citation.
6. Save the explanation as a note.
7. Generate a mind map or flashcards.
8. Complete a short quiz.
9. Review mistakes and see the next recommended study task.

The journey is successful only if source accuracy and the learner's understanding improve without adding unnecessary interface complexity.
