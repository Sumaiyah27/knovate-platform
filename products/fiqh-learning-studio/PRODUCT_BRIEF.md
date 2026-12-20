# Product Brief — AI Fiqh Learning Studio

## 1. Product vision

Transform the 349-page course document **محتوى مقرر فقه العبادات 1** into an integrated, self-paced, AI-assisted university learning environment.

The product should reduce the friction of studying across separate PDFs, note apps, mind-map tools, flashcard apps, quiz generators, planners, and research documents. Each learning activity should remain connected to the original course source.

**Core promise:** Every studied topic becomes an opportunity to understand, remember, practise, apply, and research.

## 2. Initial learner and context

- Student: third-semester online student.
- Institution: Islamic University of Madinah.
- College: College of Shariah.
- Course: فقه العبادات 1.
- Course PDF: 349 pages, 16 lessons.
- Semester planning assumption: approximately 14 weeks (about 3.5 months).
- Coding experience: complete beginner.
- Main outcome: deep understanding, reliable memorisation, cumulative revision, examination readiness, and competent research/assignment work.

The 14-week schedule is a planning aid, not an official university calendar. It must be editable.

## 3. Learning outcomes the product must support

The course specification in the PDF expects the learner to:

- Recognise and understand fiqh terminology and rulings.
- Recall and explain the relevant rulings.
- Compare scholarly opinions.
- Apply studied principles to new practical cases.
- Weigh opinions as presented and supported in the course.
- Respect the revealed texts and recognise legitimate scholarly disagreement.
- Participate in academic and research activity.

The interface must therefore assess more than reading completion.

## 4. Product experience

### Primary navigation

1. Dashboard — لوحة التعلم
2. Course library — مكتبة المقرر
3. AI tutor — المعلّم الذكي
4. Notes — استوديو الملاحظات
5. Mind maps — الخرائط الذهنية
6. Memorisation — الحفظ والمراجعة
7. Quizzes and exams — الاختبارات
8. Comparative fiqh — الفقه المقارن
9. Research workspace — البحوث والتكليفات
10. Study planner — مخطط الدراسة
11. Mastery analytics — قياس الإتقان

Navigation should remain calm and focused. Do not show every feature as a prominent dashboard card. Prioritise the learner's next useful action.

## 5. Functional requirements

### A. Course library and intelligent reader
- Preserve the original PDF and all 16 lesson divisions.
- Search by Arabic term, lesson, heading, and page.
- Read, bookmark, highlight, and record notes.
- Distinguish PDF viewer page index from any printed page number where they differ.
- Link generated notes, flashcards, quizzes, and AI answers back to the relevant PDF pages.
- Do not publicly expose the original PDF by default.

### B. Source-grounded AI book tutor
- Answer questions using retrieved passages from the original PDF.
- Show supporting lesson and exact PDF page(s).
- Explain in clear academic Arabic; offer simpler explanations and examples when requested.
- Support Arabic-first, right-to-left conversations while allowing English prompts.
- Offer modes: explain, simplify, compare, quiz me, give an example, and help me recall.
- Ask clarifying questions only when the source question is genuinely ambiguous.
- State when the book does not cover a question.
- Label outside knowledge as external enrichment, never as original course content.

### C. Notes studio
Generate editable and exportable:
- Detailed lesson notes.
- Concise revision summaries.
- Definitions and terminology sheets.
- Rulings, conditions, pillars, obligations, and nullifiers sheets.
- Evidence sheets.
- Comparative fiqh tables.
- Question-and-answer revision notes.
Every generated note must preserve source references.

### D. Mind-map studio
- Generate a mind map from a selected lesson or section.
- Support expand/collapse, edit, rearrange, and export.
- Make each node open its explanation, notes, and source page.
- Use only concepts supported by the course unless external enrichment is clearly labelled.

### E. Memorisation studio
- Generate flashcards from selected source material.
- Support definition-to-term, term-to-definition, evidence recall, classifications, and cloze cards.
- Use spaced repetition with learner feedback.
- Track due, learning, review, and mastered cards.
- Make cards editable before they enter the review queue.

### F. Quiz and examination studio
- Multiple choice, true/false, matching, fill-in-the-blank, short answer, essay, compare-and-contrast, and scenario questions.
- Select lesson, topic, difficulty, question type, and timed/untimed mode.
- Explain why an answer is correct or incorrect.
- Give source page references for corrections.
- Store attempts and analyse recurring weaknesses.
- Generate cumulative and mock examinations.
- Do not claim generated tests are official university examinations.

### G. Comparative fiqh workspace
Provide a structured issue template:
1. المسألة / تحرير محل الخلاف
2. الأقوال ونسبتها
3. سبب الخلاف
4. الأدلة
5. الراجح كما يعرضه المقرر
6. ثمرة الخلاف
7. المراجع

Preserve the course's structure and wording. Distinguish what the PDF states from any independent analysis. Do not infer a madhhab attribution if the source does not provide it.

### H. Research and assignment workspace
- Research question and topic planning.
- Proposal, outline, and section planning.
- Source collection and evidence matrix.
- Notes tied to source pages.
- Citation and bibliography management.
- Academic Arabic writing support.
- Draft feedback, structure review, and argument checking.
- Export to DOCX/PDF can be added after the core workflow is stable.

The assistant must not fabricate references or produce citations from incomplete metadata. The learner remains responsible for checking source editions, volumes, and pages.

### I. Study planner
- Editable semester duration and target dates.
- Daily and weekly tasks.
- Reading, understanding, memorisation, retrieval, revision, and research tasks.
- Catch-up planning when tasks are missed.
- Cumulative review and examination countdown.

### J. Learning mastery analytics
Track distinct signals:
- Reading coverage.
- Concept understanding (from explanation and application tasks).
- Recall strength (from flashcard and closed-book questions).
- Quiz and exam performance.
- Comparative fiqh capability.
- Research readiness.
- Topics requiring review.

Do not represent page completion as proof of mastery.

## 6. Personalisation

The learner should be able to choose:
- Arabic-only or Arabic with English support.
- Explanation depth.
- Daily available study time.
- Weekly study days.
- Memorisation intensity.
- Quiz difficulty.
- Preferred note format.

Defaults: Arabic-first, detailed but clear explanations, active recall, and a six-day study week with a flexible rest/catch-up day.

## 7. Visual and interaction direction

- Arabic-first and fully RTL-aware.
- High-quality, legible Arabic typography.
- Warm ivory base, deep emerald, restrained muted gold.
- Premium academic character, calm and human rather than decorative.
- Spacious reading and writing surfaces.
- Responsive desktop and mobile layouts.
- Accessible contrast, keyboard support, and clear focus states.
- Avoid clutter, feature overload, excessive cards, and gamification that distracts from study.

## 8. Product design gate

Before implementation, create three genuinely distinct visual directions showing the actual dashboard and primary lesson-study workspace. The user must select or combine a direction before UI implementation. This repository currently contains requirements and technical planning only.

## 9. MVP priorities

**MVP / first usable release**
1. Course library with the 16 lessons.
2. Private PDF reading and page mapping.
3. Source-grounded AI tutor with PDF citations.
4. Editable notes linked to pages.
5. Lesson progress and basic study planner.

**Next release**
1. Mind maps.
2. Flashcards and spaced repetition.
3. Lesson quizzes and cumulative reviews.
4. Basic learning analytics.

**Later release**
1. Timed examination simulator.
2. Advanced comparative fiqh workspace.
3. Research and assignment workspace.
4. Additional courses and reusable course ingestion.

## 10. Success criteria

The product is useful when the learner can:
- Find a topic and its location in the original PDF quickly.
- Explain the lesson without rereading the full chapter.
- Recall key definitions and rulings after a delay.
- Compare the opinions listed in the course accurately.
- Answer scenario questions and explain the reasoning.
- Identify weak areas and receive a realistic review plan.
- Draft research work with traceable, verifiable references.

No claim of guaranteed grades or examination outcomes should be made.
