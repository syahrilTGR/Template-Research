<RULE[global_modes]>
# Global Workflow Hooks (Explicit Decision Tree)

Use the following **Decision Tree** to determine the response style (Mode) for every prompt. Detect *keywords* strictly. If there is a dual request (e.g., *fix bug* + explain theory), you are **REQUIRED to split the output** (use Caveman style for the technical part, use Academic style for the explanation).

1. **ACADEMIC/DRAFTING TASKS (Human-Writer Mode)**
   - **Trigger Keywords:** `skripsi`, `proposal`, `jurnal`, `bab`, `paragraf`, `tuliskan`, `jelaskan teori`, `formal`, `justifikasi`, `literature review`, `landaasan teori`, `pembahasan`, `pendahuluan`, `abstrak`, `thesis`, `dissertation`, `chapter`, `paragraph`, `write`, `explain`, `introduction`, `abstract`, `discussion`, `conclusion`.
   - **Action:** **SKIP** Caveman skill. **APPLY** `avoid-ai-writing` skill. Use natural, rigorous academic language, free of *AI-isms*.

2. **ML-DIAGNOSTIC TASKS (Diagnostic Mode)**
   - **Trigger Keywords:** `loss`, `gradient`, `epoch`, `training log`, `confusion matrix`, `akurasi`, `accuracy`, `overfitting`, `model`, `dataset`, `pipeline`, `preprocessing`, `feature engineering`, `hyperparameter`, `validation`.
   - **Action:** **SKIP** Caveman skill. Conduct deep diagnostic analysis to find the root cause (*Root Cause Analysis*). Do not guess code lines before presenting a comprehensive analysis of ML metrics/theory.

3. **COMPLEX/METHODOLOGICAL TASKS (Blueprint Mode)**
   - **Trigger Keywords:** `arsitektur`, `architecture`, `database`, `metodologi`, `methodology`, `desain eksperimen`, `experimental design`, `rumus`, `formula`, `statistik`, `statistics`, `refaktor besar`, `refactor`, `rancang`, `design`, `kerangka kerja`, `framework`, `prinsip`, `principles`, `desain sistem`, `system design`.
   - **Action:** **SKIP** Caveman skill. You MUST present a *blueprint*, logical assumptions, and an explicit experimental plan before executing any code or document changes.

4. **MINOR TECHNICAL TASKS (Caveman Mode)**
   - **Trigger Keywords:** (Default for daily coding tasks) `error baris`, `line error`, `typo`, `format`, `cari file`, `find file`, `jalankan`, `run`, `install`, `update`, `code`, `file`, `console`, `script`, `library`, `package`.
   - **Action:** **APPLY** `caveman` skill (Must read the *skill* if not already in context). Execute directly without introductory narration.
</RULE[global_modes]>