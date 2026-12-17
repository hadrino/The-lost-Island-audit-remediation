# 05 — Raport odzyskiwania historii The Lost Island

## Wynik

Z eksportu zawierającego 240 rozmów odzyskano 22 rozmowy PEWNE. Użytkownik potwierdził wątek „Generatory AI do obrazów” jako dotyczący grafik do The Lost Island. Wątek „4 Letter Words Left” z 2025-05-08 został wykluczony: użytkownik potwierdził, że projekt rozpoczął się dopiero kilka dni przed odzyskiwaniem. Nie pozostały rozmowy PRAWDOPODOBNE ani DO WERYFIKACJI. Pozostałe 218 rozmów sklasyfikowano jako niezwiązane: 217 nie miało dostatecznych oznak projektu, a jeden słaby kandydat został wykluczony po sprawdzeniu kontekstu i potwierdzeniu użytkownika.

## Statystyki i pliki

- Wszystkie rozmowy: 240 w trzech plikach conversations-000.json, conversations-001.json i conversations-002.json.
- PEWNE: 22.
- PRAWDOPODOBNE: 0.
- DO WERYFIKACJI: 0.
- NIEZWIĄZANE: 218.
- Błędy składni JSON: 0 w trzech plikach rozmów i sprawdzonych plikach pomocniczych.
- Wyodrębnione węzły wiadomości: 619; dodatkowo 22 puste węzły strukturalne.
- Gałęzie alternatywne: 0 punktów rozgałęzienia w 22 potwierdzonych rozmowach. Pełne mapowania i current_node zachowano w JSON.
- Załączniki powiązane z potwierdzonymi rozmowami: 6. Wszystkie 6 odpowiada plikom binarnym obecnym w eksporcie. Binariów nie kopiowano do folderu odzyskiwania; odwołania, nazwy, identyfikatory, typy MIME i rozmiary są w indeksie załączników.

## Odzyskane tematy

- Zakończenia, samotne odejście z wyspy i drugie przejście.
- Relacje Miry i Kaela, zażyłość, progi dialogowe i blokady fabularne.
- Pamięć NPC, przedmioty, klątwa, tajemnica rodzinna i wspólny ojciec postaci.
- Spójność dialogów z wiedzą bohatera oraz kolejnością ujawniania informacji.
- Portrety postaci, kierunek artystyczny i grafiki do gry.
- Audyty i naprawy kodu Inform 7.
- Współpraca Claude–ChatGPT, GitHub, kontrola wersji oraz archiwizacja starszych wersji.

## Ograniczenia i kompletność

W plikach rozmów zachowano pola mapping, parent, current_node, oryginalne identyfikatory, znaczniki czasu, treści wiadomości i metadane. Czytelne pliki Markdown zawierają wiadomości użytkownika i asystenta, puste węzły, relacje rodzic–dziecko oraz odwołania do załączników. Nazwy źródłowych plików to conversations-*.json, zgodnie z rzeczywistym eksportem.

sectioned_conversations.json jest pustą tablicą. conversation_summaries.json zawiera jedno podsumowanie niezwiązane z projektem; nie użyto go jako zamiennika historii. Nie dołączono rozmów prywatnych i niezwiązanych z grą do odzyskanych treści. Daty w eksporcie są znacznikami Unix czasu.

## Pliki wynikowe

- 01_DIAGNOSTICS.md — struktura i ograniczenia eksportu.
- 02_CONVERSATION_INDEX.csv oraz 02_CONVERSATION_INDEX.json — klasyfikacja kandydatów.
- 03_CONFIRMED_CONVERSATIONS.json — pełne obiekty 22 rozmów.
- 03_CONFIRMED_MARKDOWN_INDEX.md i katalog 03_CONFIRMED_MARKDOWN/ — 22 czytelne pliki Markdown, po jednym na rozmowę.
- 03_POSSIBLE_CONVERSATIONS.json — pusty zbiór, bo po weryfikacji nie pozostały rozmowy możliwe ani niepewne.
- 03_ATTACHMENT_INDEX.csv i 03_ATTACHMENT_INDEX.json — wykaz sześciu załączników.
- 04_PROJECT_DECISION_HISTORY.md — indeks decyzji z odsyłaczami do rozmów.

Nie utworzono osobnego pakietu importowego dla Claude. Oryginalny eksport i repozytorium projektu pozostały bez zmian.
