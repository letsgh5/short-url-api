---
name: commit-msg
description: Układa komunikat commita w konwencji Conventional Commits zgodnie z CLAUDE.md (typ, zakres, bez stopek i podpisów) na podstawie staged diffu.
disable-model-invocation: true
---

## Instrukcje

1. Uruchom w terminalu, w korzeniu repo: `git status --short`, `git diff --staged --stat`, `git diff --staged | head -400` oraz `git log --format='%s' -10`.
   Nie uruchamiaj innych komend poza tymi czterema.
2. Ustal typ z listy: `feat`, `fix`, `docs`, `test`, `chore`, `refactor`. Dodaj zakres w nawiasach, jeśli zmiana dotyczy jednego obszaru, np. `feat(frontend):`, `test(api):`, `chore(ci):`.
3. Napisz temat w trybie rozkazującym, małymi literami, bez kropki na końcu, do 72 znaków. Opisuj, co zmiana robi, a nie jak.
4. Treść (opcjonalna) wyjaśnia dlaczego, gdy nie jest to oczywiste. Oddziel ją od tematu pustą linią.
5. Nie dodawaj `Co-Authored-By`, stopek o Claude ani żadnych podpisów. Tak stanowi `CLAUDE.md`.
6. Jeśli w indeksie są zmiany z różnych obszarów, zaproponuj podział na osobne commity i zapytaj, zanim cokolwiek zatwierdzisz.
7. Pokaż gotowy komunikat w bloku kodu. Nie uruchamiaj `git commit` ani `git push`. Decyzję podejmuje użytkownik.
