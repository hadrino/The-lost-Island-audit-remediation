# Issue work list and chat prompts

Baseline and evidence are in [TECHNICAL_AUDIT_B6D0DC7.md](TECHNICAL_AUDIT_B6D0DC7.md). Check the current branch and commit when starting each chat. The baseline may have moved.

## Work list

| Order | Work | IDs | Completion check |
|---|---|---|---|
| 1 | Ending and NG+ logic | END-01–03 | Romantic and final solo departures show the intended text and reach the intended end state. First eligible solo departure enters NG+ once. |
| 2 | Music choices | MUS-01 | Correct and incorrect tune selections give feedback and close the menu. |
| 3 | Vault command | PAR-01 | The agreed command opens the door after learning the phrase; prerequisites remain enforced. |
| 4 | Dialogue decisions | DLG-01–03 | Document decisions on waiting, ordinary tier choices and collapse during conversation. Implement only approved behaviour. |
| 5 | Affection bounds | REL-01 | Negative replies respect the agreed range and rivalry thresholds still behave as intended. |
| 6 | Regression scenarios | END, DLG, MUS, PAR, REL | Fresh-copy tests cover the agreed outcomes and distinguish script failures from gameplay defects. |

## Prompt 1 — Ending and NG+

```text
Pracuj w repozytorium The Lost Island. Przeczytaj AGENTS.md, Documentation/TECHNICAL_AUDIT_B6D0DC7.md i Documentation/NEW_GAME_PLUS.md. Sprawdź bieżący commit oraz aktywny story.ni.

Zajmij się END-01–03. Audyt wykazał dwie definicje „To conclude the story”. Po romansie gra wypisuje samotne zakończenie, a po drugim odpłynięciu nadal przyjmuje ruchy. Zbadaj kolejność reguł i odtwórz przypadki na kopii projektu.

Najpierw przedstaw minimalną propozycję, konsekwencje i macierz testów dla romansu, samotnego wyjścia, collapse oraz drugiego cyklu. Poczekaj na zgodę przed zmianą kodu. Priorytet collapse względem NG+ wymaga decyzji autora. Po zatwierdzeniu skompiluj i przetestuj kopię, podaj wyniki oraz diff. Nie zmieniaj archiwum, oryginalnego projektu ani assetów. Nie wykonuj commitów i pushów.
```

## Prompt 2 — Music choices

```text
Przeczytaj AGENTS.md i audyt Documentation/TECHNICAL_AUDIT_B6D0DC7.md. Zajmij się MUS-01 w aktywnym story.ni.

Odtwórz w Grove wybór poprawnej i błędnej melodii po zdobyciu odpowiednich umiejętności i instrumentu. Audyt wykazał brak tekstu reakcji i utrzymanie menu. Sprawdź reguły Check/Carry out/Last carry out picking i tune-menu-open. Uwzględnij rozmowy korzystające z tego samego działania.

Przedstaw przyczynę, minimalną zmianę i testy. Poproś o zgodę na zmianę kodu. Po zatwierdzeniu sprawdź wszystkie trzy instrumenty, błędny numer i ponowną rozmowę. Testuj na kopii. Bez zmian archiwum, assetów, commitów i pushów.
```

## Prompt 3 — Vault command

```text
Przeczytaj AGENTS.md i audyt Documentation/TECHNICAL_AUDIT_B6D0DC7.md. Zbadaj PAR-01.

W Ruins polecenie SAY SAEL RUUN VAREN zwraca „There is no reply”, a SAY SAEL RUUN VAREN TO STONE DOOR działa po spełnieniu warunków. Sprawdź konflikt składni parsera z akcją speaking. Porównaj zachowanie przed poznaniem frazy, przed ujawnieniem drzwi i po otwarciu Vault.

Zaproponuj minimalną zmianę akceptującą uzgodnioną składnię. Najpierw przedstaw propozycję i skutki dla innych poleceń, potem czekaj na zgodę. Po zatwierdzeniu przetestuj kopię. Nie zmieniaj archiwum ani oryginalnego projektu. Bez commitów i pushów.
```

## Prompt 4 — Dialogue decisions

```text
Przeczytaj AGENTS.md, Documentation/DIALOGUE_AUTHORING.md oraz audyt. Zajmij się decyzjami DLG-01–03.

Sprawdź zachowanie „need more time” w tier 6 obu postaci, konieczność wybrania wszystkich odpowiedzi oraz rozmowę rozpoczętą przed triangle-collapse. Opisz obecne zachowanie i warianty wraz z konsekwencjami dla gracza. Poproś autora o decyzje dotyczące tych trzech punktów. Nie zmieniaj kodu ani dialogów przed zatwierdzeniem.

Po decyzji zaproponuj minimalny zakres i testy obu postaci. Zmiany dialogów muszą respektować tabele i workflow projektu. Bez zmian archiwum, assetów, commitów i pushów.
```

## Prompt 5 — Affection bounds

```text
Przeczytaj AGENTS.md i audyt. Zbadaj REL-01. NORTH / TALK TO MIRA / 4 / MOOD daje -1 w świeżej grze. Sprawdź wszystkie miejsca zmiany sympatii, w tym nagrody, kary i rivalry.

Zaproponuj minimalną zmianę dla zakresu 0–10 i testy wartości granicznych. Wyjaśnij wpływ na progi znajomości, nauki i wyznania. Czekaj na zgodę przed zmianą źródła. Po zatwierdzeniu testuj kopię. Bez commitów i pushów.
```

## Prompt 6 — Regression coverage

```text
Przeczytaj AGENTS.md, Documentation/TECHNICAL_AUDIT_B6D0DC7.md i Documentation/NEW_GAME_PLUS.md. Przygotuj plan regresji dla bieżącego main po decyzjach i poprawkach z listy problemów.

Uwzględnij oba romanse, samotne wyjścia, collapse, NG+, wszystkie cztery pamięci i umiejętności, Vault, muzykę i granice sympatii. Dla każdej próby podaj stan początkowy, polecenia i oczekiwany wynik. Uruchamiaj niezależne sesje na kopii i zachowaj transkrypcje. Oddziel błędny skrypt od błędu gry.

Najpierw przedstaw plan i proponowane pliki testowe do zatwierdzenia. Nie zmieniaj aktywnego źródła ani dokumentacji bez zgody. Nie wykonuj commitów i pushów.
```
