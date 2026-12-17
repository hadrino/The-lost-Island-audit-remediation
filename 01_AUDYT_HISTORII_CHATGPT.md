# The Lost Island — audyt historii ChatGPT

**Data eksportu:** 2026-12-17  
**Zakres:** 22 potwierdzone rozmowy projektowe z eksportu ChatGPT, 6 odzyskanych załączników, archiwum Claude v1–v9 i Stage 2 oraz materiały projektu dostępne w bieżącym kontekście.  
**Zasada:** decyzje użytkownika, propozycje asystentów, obserwacje kodu i kwestie nierozstrzygnięte są rozdzielone. Nie traktować propozycji jako zatwierdzonych decyzji.

## 1. Źródła i kompletność audytu

- Odzyskano i przeanalizowano 22 rozmowy zaklasyfikowane jako związane z The Lost Island spośród 240 rozmów eksportu ChatGPT.
- Indeks wykazał 619 węzłów wiadomości oraz 22 puste węzły strukturalne.
- Odzyskano wszystkie 6 załączników powiązanych z tymi rozmowami.
- Załączniki obejmowały: trzy pliki tekstowe, dwa obrazy i archiwum `Claude_Versions_v1-v9.zip`.
- `Pasted text(2).txt` jest historycznym snapshotem `story.ni` o rozmiarze 74 298 B. Nie jest to dowód aktualnego stanu `main`.
- `Pasted text(1).txt` to inwentarz PowerShell; potwierdza m.in. obecność plików Build/Index, ale sam nie dowodzi poprawnej kompilacji snapshotu.
- Archiwum Claude zawiera wersje v1–v9 oraz pliki Stage 2.
- Audyt nie jest dowodem kompilacji ani przejścia testów. W szczególności nie znaleziono potwierdzenia ponownego testu Stage 2 po `stage2_fix.ni`.

## 2. Zasady współpracy i bezpieczeństwo repozytorium

### Ustalone zasady użytkownika

- GitHub jest źródłem prawdy; aktualny branch `main` i plik `The lost Island - Git.inform/Source/story.ni` są punktem odniesienia.
- Claude, Codex i ChatGPT pracują niezależnie; współdzielenie zmian odbywa się przez GitHub.
- Oryginalny projekt `The lost Island.inform` pozostaje nietknięty.
- `Archive/Claude/` jest archiwum historycznym tylko do odczytu. Wersje v1–v9 i Stage 2 należy zachować bez zmian.
- Bez wyraźnej zgody obowiązuje tryb tylko do odczytu: bez edycji, patchowania, przenoszenia, usuwania, commitów i pushy.
- Analiza, review lub propozycja nie oznaczają zgody na modyfikację.
- Dokumentacja nie daje automatycznie zgody na zmianę kodu gry.
- Zachowywać istniejącą funkcjonalność, dialogi i narrację; zmiany mają być minimalne i nie mogą wprowadzać niezamówionych mechanik ani fabuły.
- Workflow: INSPECT → ANALYSE → EXPLAIN → PROPOSE → WAIT FOR APPROVAL → IMPLEMENT → REVIEW → TEST.
- Po autoryzowanej zmianie sprawdzić diff, zakres plików, kompilację Inform 7 i scenariusze gameplayowe. Nie deklarować sukcesu bez wyników testów.

### Stan repozytorium / dokumentacji

- Repozytorium: `hadrino/The-lost-Island---Git`, branch `main`.
- Aktywny plik: `The lost Island - Git.inform/Source/story.ni`.
- Lokalna ścieżka robocza: `C:\Users\Adrian\Documents\Inform\Projects\The lost Island - Git`.
- Dokumentacja została przygotowana na branchu `docs/project-documentation-draft`, w folderze `Documentation/`: `PROJECT_OVERVIEW.md`, `GAME_MECHANICS.md`, `CHARACTER_SYSTEMS.md`, `NEW_GAME_PLUS.md`, `DEVELOPMENT_HISTORY.md`, `KNOWN_ISSUES.md`, `DEVELOPMENT_WORKFLOW.md`.
- Ten branch dokumentacji jest draftem; nie został scalony do `main`. Nie traktować go jako pełnej dokumentacji końcowej.
- Archiwum Claude obejmuje v1–v9, `stage2_second_playthrough.ni` i `stage2_fix.ni`.

## 3. Historia rozwoju — Claude v1–v9

- **v1:** Mira jako jedyna postać; prosta ścieżka; próg wyznania 5; maksymalna nagroda affection z rozmów 6.
- **v2:** dodano Kaela, ogólne zasady dialogów i prezentów, Tidepools/sea glass oraz zakończenie zależne od romansów.
- **v3:** odejście ręczną komendą `sail away` w Cove zamiast automatycznego końca przy Cliff; Shrine, Cove, tablet i menu.
- **v4:** jedno `talk to` prowadzi przez całą rozmowę; kolejne menu wyświetlane bez ponownego rozpoczynania rozmowy.
- **v5:** czwarte menu Miry, `last stage` per postać, ukryta łódź/Cove i kilka sposobów odkrycia; różne limity affection Miry i Kaela.
- **v6:** nicknames i czułe zwroty zależne od familiarity, od affection co najmniej 4.
- **v7:** sześć tierów relacji, blokady, rivalry, progi affection 6/8, wyznanie od 8 i triangle collapse.
- **v8:** skills, instrumenty, songbird, Grove, Ruins/Vault, manuskrypt i fraza starożytna.
- **v9:** cztery wspomnienia odblokowywane przez cztery prezenty; przeniesione lokacje przedmiotów; usunięto dawną nagrodę songbirda z Brass Dividers.
- **Stage 2:** NG+, reset relacji, zachowanie wiedzy, inventory, przedmiotów trzymanych przez NPC, skills i memories. `stage2_fix.ni` był poprawką po problemach w pierwszym podejściu.

## 4. Decyzje fabularne i świat

### Postacie i rodzina

- Mira i Kael mają wspólnego ojca.
- Rybak z opowieści Kaela i latarnik z opowieści Miry to ta sama osoba.
- Tożsamość ojca ma być twistem ujawnionym dopiero przez grób i połączenie fragmentów fotografii.
- Dialogi o rybaku i latarniku muszą pozostać bez zmian; nie ujawniać wcześniej, że chodzi o tę samą osobę.
- Nie ustalono, czy Mira i Kael mają tę samą matkę. Wcześniejsza sugestia o różnych matkach nie była decyzją użytkownika.
- Mira jest Mirabel; na początku nie pamięta pełnego imienia, używa formy „Mira”. W Tier 6 przypomina sobie „Mirabel”.
- Bohater nie zna imienia Kaela, zanim Kael się przedstawi. Bohater nie zna klątwy, zanim zostanie mu wyjaśniona.
- W NG+ bohater zachowuje wiedzę i pamięta imiona, mimo że NPC go nie pamiętają.

### Klątwa i zakończenia

- Klątwa istniała przed przybyciem gracza; gracz jej nie spowodował.
- Powoduje stopniowy zanik pamięci mieszkańców.
- Śmierć ojca może być przyczyną lub katalizatorem klątwy, ale mechanizm nie został ostatecznie rozstrzygnięty.
- Nie ustalono, czy klątwa wpływa na fizyczny świat. Nie dodawać nowych sił magicznych bez potrzeby.
- Ukryte zakończenie: gracz, Mira i Kael opuszczają wyspę razem po odkryciu prawdy i przełamaniu klątwy. Konkretne warunki relacji były propozycją, nie zatwierdzoną finalną specyfikacją.
- Triangle collapse: oboje osiągają maksymalną bliskość przed wyznaniem, oboje stają się hostile, brak romansu i Tier 6, pozostaje samotne zakończenie. Wcześniejsza relacja między tym zakończeniem a NG+ była nierozstrzygnięta; aktualny `main` ma już konkretną gałąź, opisaną w porównaniu poniżej.

### Geografia, topografia i hydrologia

- Wyspa leży na Pacyfiku, ale klimat nie jest tropikalny.
- Wyspa erozyjna, granitowo-wapienna, bez wulkanów.
- Zarys inspirowany Rakiura / Stewart Island: północ wyraźnie większa, południe asymetryczne, skaliste cyple i zatoczki.
- Najwyższy punkt na wschodzie; latarnia na nim, niewidoczna z Beach.
- Beach leży na południu przy największej zatoce, nie w centrum.
- Z Beach widać południową część wyspy, Tidepools i kierunek Spring, część Cliff, ale nie Lighthouse.
- Z Cliff widać Beach i Lighthouse.
- Cove może być widoczna od morza, ale ukryta od strony lądu.
- Wreck na zachodzie; Tidepools na południu. Tidepools mogą być geograficznie bliżej Wreck, niż sugeruje sieć przejść.
- Beach → Tidepools: geograficznie droga najpierw na zachód, potem na południe wzdłuż zatoki.
- Spring jest osobną lokacją za Tidepools. Nie scalać automatycznie cieków wodnych ani nie tworzyć połączeń hydrologicznych bez potwierdzenia.
- Ciek wodny widoczny z Beach jest odrębny od koncepcji strumienia i jeziora przy Ruins. Użytkownik odrzucił automatyczne połączenie Spring → Tidepools → Beach.
- Przy dawnym domu ojca Miry i Kaela ma być co najmniej jedna studnia.
- Ukryte lokacje i zatoki nie są widoczne z głównych tras.
- Mapa jest odręczna, amatorska, rysowana przez bohatera podczas eksploracji. Pierwsza mapa może mieć błędne kontury i proporcje; NG+ stopniowo ją poprawia. Nie oznaczać niezbadanych obszarów znakami zapytania.
- Nie generować mapy, zanim geografia zostanie ustalona.

## 5. Mechaniki i reguły dialogów

### Relacje

- Mira i Kael mają niezależne relacje: affection, attitude, familiarity, romance, rivalry.
- Wersja kodu `main` używa affection 0–10; użytkownik zaznaczył, że zakres nie jest niezmienny i może zostać zmieniony, jeśli poprawi gameplay.
- Wzrost affection jednej postaci przy progach 6 i 8 może obniżyć affection rywala.
- Wyznanie wymaga affection 8; rywal staje się indifferent albo hostile zależnie od poziomu affection.
- Familiarity odblokowuje się przy affection co najmniej 4 i friendly; wpływa na sposób zwracania się postaci.
- System ma sześć tierów dialogowych dla każdej postaci.
- Tier 1 ma cztery opcje dla obu postaci; pozostałe tiery zwykle trzy.
- Tiers 1–5 wymagają wybrania wszystkich dostępnych opcji; Tier 6 jest wyjątkiem — wystarczy jedna opcja.
- Dodatkowe linie mogą być dostępne po rozmowie z drugim NPC.
- Rozmowy powinny być kontynuowane automatycznie po wyborze; nie wymagać ponownego `talk to` po każdej opcji.
- Wcześniejsze problemy obejmowały błędy składni Inform 7, nieprawidłowe przechodzenie między tierami i niepełną obsługę wszystkich opcji w reakcjach.

### Umiejętności

- Cztery ścieżki: Cartography, Glyph Reading, Ancient Language, Music; każda 0–3.
- Mira uczy Cartography, Glyph Reading i Ancient Language; Kael uczy Music.
- Nauka zależy od relacji i praktyki/odkryć.
- Mastering trzech umiejętności Miry ujawnia kamienne drzwi w Ruins.
- Muzyka wiąże się z trzema instrumentami: clay ocarina, reed pipe, silver flute; poprawne melodie odblokowują reakcję songbirda.
- Wcześniej otwarte pytania obejmowały nagrodę za flet, zawartość Vault, zachowanie `learn ancient language` po opanowaniu języka oraz Tier 4 Kaela w NG+.

### Cztery wspomnienia

- Silver Amulet → Mira; osobne wspomnienie.
- Green Sea Glass → Kael; osobne wspomnienie.
- Brass Dividers → Mira; osobne wspomnienie.
- Worn Songbook → Kael; osobne wspomnienie.
- Każde wspomnienie odblokowuje się tylko raz, niezależnie od kolejności zdobycia, i nie ujawnia tożsamości ojca ani nie łączy bezpośrednio rybaka z latarnikiem.
- Nagrody affection za prezenty powinny zostać zachowane.
- NPC zachowują przedmioty otrzymane od gracza w NG+.

## 6. NG+ — ustalenia i odrzucone rozwiązania

- W NG+ resetują się przede wszystkim relacje i pamięć NPC o bohaterze: affection, attitude, romance, familiarity, warning/fulfilment, postęp dialogów i wybrane dane wyborów.
- NPC początkowo nie rozpoznają bohatera; gracz musi ponownie zbudować relacje.
- Gracz zachowuje wiedzę, imiona, przedmioty znalezione w pierwszym przejściu, umiejętności i postęp nauki.
- NPC zachowują przedmioty otrzymane od gracza.
- Odblokowane wspomnienia pozostają aktywne.
- Zachowane mają być translated texts, practice counters i wiedza o wyspie, zgodnie z komentarzem Stage 2.
- Rywalizacja nie ma być wyłączana w NG+.
- Odrzucono wcześniejszą propozycję resetowania umiejętności/odkryć i wyłączania rivalry.
- W historycznych testach testy w jednej sesji współdzieliły stan; przed każdym testem wymagany restart.
- `second-cycle` początkowo uruchamiał przejście, ale występował podwójny opis Beach i brak tekstu samotnego odejścia.
- `second-cycle-ends` był niewiarygodny, bo testy współdzieliły stan.
- Claude przygotował `stage2_fix.ni`; brak potwierdzenia wyników ponownych testów po poprawce.

## 7. Odzyskane problemy i ryzyka techniczne

- Historyczny snapshot 74 298 B zawierał dwie definicje `To conclude the story`; obecny `main` również zawiera definicję w Section 7 oraz drugą w Section 16. Wymaga sprawdzenia kompilatorem Inform 7 — nie zakładać, że to poprawne lub błędne bez kompilacji.
- W kodzie dialogów historycznie występowały błędy i rozjazdy między liczbą opcji a reakcjami. Aktualny `main` należy testować osobno dla każdego tieru i postaci.
- Tabela `Dialogue Choices` ma kolumny `extra choice`, `choice available`, `choice chosen`, ale aktualnie wszystkie wiersze zdefiniowane w tabeli mają `extra choice = false`, a `choice text = --`. Funkcje dodatkowych opcji istnieją, lecz nie widać w tej tabeli skonfigurowanych opcji dodatkowych.
- Testy zapisane na końcu `story.ni` nie są dowodem, że testy przeszły.
- `stage2_fix.ni` i historyczny snapshot nie są aktualnym źródłem prawdy; porównywać je z `main`, nie zastępować nimi `main`.
- Nie ma podstaw, by uznać Stage 2 za przetestowany end-to-end.
- Nie rozstrzygnięto, czy samotne zakończenie po triangle collapse powinno przechodzić w NG+. Aktualny kod `main` traktuje triangle collapse jako wyjątek przed warunkiem NG+ i kończy tę ścieżkę samotnie.

## 8. Grafiki i materiały Gemini

- Dwa PDF-y stanowią całą historię rozmów Gemini: `The Lost Island.pdf` (37 stron) i `Secluded Island Beach.pdf` (31 stron).
- Oryginalne grafiki użytkownika są na Google Drive; integracja Google Drive w ChatGPT była niedostępna/wyłączona przez administratora.
- Oficjalna lista portretów obejmuje 32 zasoby w sekcjach 5A–5C: 6 podstawowych ujęć, 8 wariantów wyposażenia, 18 emocji.
- Nie zakładać, że każdy plik graficzny jest portretem ani że każda grafika jest finalna.
- Ostateczność grafiki wymaga dowodu akceptacji w transkrypcie albo potwierdzenia użytkownika; nie określać jej wyłącznie na podstawie wyglądu.
- Pipeline uzgodniony: inwentaryzacja metadanych i SHA-256, contact sheets z ID, porównanie wizualne z transkryptami/briefami, klasyfikacja FINAL / KEEP / DUPLICATE / REJECTED / UNRESOLVED, manifest nazw i uzasadnień.
- Exact duplicates (SHA-256) rozdzielać od visual near-duplicates (pHash).
- Nie usuwać ani nie zmieniać nazw plików bez zatwierdzenia.
- Grafiki pobrano lokalnie do `Assets/Portraits/` i `Assets/Backgrounds/` w repo; Codex otrzymał zadanie wyłącznie inwentaryzacyjne, bez zmian plików i repo.
- Portret Miry: docelowo jasne włosy; z jednego wcześniejszego obrazu o ciemnych włosach użytkownik chciał zachować przede wszystkim styl/wyraz twarzy, nie kolor włosów.

## 9. Porównanie ustaleń z aktualnym `main/story.ni`

**Źródło:** `hadrino/The-lost-Island---Git`, branch `main`, plik `The lost Island - Git.inform/Source/story.ni`, odczyt 2026-12-17.  
**Uwaga:** porównanie jest statycznym przeglądem treści kodu; nie wykonano kompilacji ani uruchomienia testów.

| Obszar | Status | Ustalenie z audytu / obserwacja w aktualnym kodzie |
|---|---|---|
| GitHub jako źródło prawdy | Zgodne | Odczytano bieżący plik z `main`; historyczny snapshot nie został użyty jako substytut. |
| Sześć tierów dla Mira/Kael | Wdrożone | `last stage` ustawiany na 6; menu i reakcje obejmują etapy 1–6. |
| Cztery opcje w Tier 1 | Wdrożone | Menu i reakcje Miry oraz Kaela obsługują 1–4. |
| Tiers 2–5: wszystkie opcje wymagane | Wdrożone w mechanice | `all available dialogue choices are complete`; przejście po zakończeniu dostępnych opcji. Wymaga testów wszystkich tierów. |
| Tier 6: jedna opcja wystarcza | Wdrożone | `has unfinished dialogue choices` zwraca no dla T6; `finish dialogue step` po pojedynczym wyborze. |
| Dodatkowe opcje po rozmowie z drugim NPC | Częściowe / nieaktywne w danych | Funkcje `unlock dialogue choice` i `show extra dialogue choices` istnieją, ale tabela ma `extra choice=false` we wszystkich widocznych wierszach; brak skonfigurowanych opcji dodatkowych. |
| Affection 0–10, progi 6/8 | Wdrożone | Ograniczenie do 10; drain rywala na progach 6 i 8. |
| Familiarity / nicknames | Wdrożone | Familiarity przy affection ≥4 i friendly; zwrot zależny od familiarity. |
| Wyznanie od 8 | Wdrożone | `Check confessing` wymaga affection co najmniej 8. |
| Triangle collapse | Wdrożone | Oboje unromanced i affection ≥10 → oboje hostile, `triangle-collapse=true`. |
| Triangle collapse → NG+? | Wymaga decyzji użytkownika | Aktualny kod sprawdza `triangle-collapse` przed warunkiem NG+ i pozostawia samotne zakończenie; historyczna intencja była niejednoznaczna. |
| Mira / Mirabel | Wdrożone | Tier 1 przedstawia się jako Mira; Tier 6 ujawnia Mirabel. |
| Wiedza o imieniu Kaela | Wdrożone w dialogu | Tier 1 zawiera pytanie „Who are you?”; przed nim narracja nazywa go „the man”. |
| Klątwa | Częściowe / do oceny narracyjnej | Mira ujawnia ją w odpowiedzi na Tier 1, opcja 1. Spójność zależy od tego, czy gracz może znać tę odpowiedź wcześniej; brak osobnego gate'a wiedzy. |
| Cztery wspomnienia | Wdrożone | Flagi i funkcje recall dla amuletu, sea glass, dividers i songbook; każda odblokowuje się tylko raz. |
| Nagrody i przedmioty przekazywane NPC | Wdrożone | Przedmioty są przenoszone do NPC; osobne reakcje i pamięci. |
| Cztery umiejętności 0–3 | Wdrożone | Cartography, Glyph, Ancient Language, Music. |
| Vault gate | Wdrożone | Drzwi ujawniane po osiągnięciu poziomu 3 w trzech umiejętnościach Miry; fraza otwiera Vault. |
| Mapa gracza / stopniowe poprawianie w NG+ | Częściowe | Kod ma `draw map`, charted rooms i zachowuje `rooms-charted`; nie znaleziono mechaniki wizualnej mapy ani jawnego ulepszania mapy w NG+. |
| Geografia lokacji | Częściowe | Beach/Cave/Shrine/Cliff/Cove/Tidepools/Spring/Wreck/Lighthouse/Grove/Ruins/Vault są zdefiniowane. Sieć przejść jest uproszczona do sąsiedztwa; nie odwzorowuje wszystkich uzgodnionych relacji geograficznych. |
| Hydrologia Spring | Potencjalna rozbieżność | Spring jest osobno za Tidepools, ale opis mówi o puli „fed by a tide channel”. Wymaga porównania z decyzją o rozdzieleniu cieków i unikaniu automatycznego połączenia. |
| Ukryta Cove | Wdrożone | Odkrywana przez logbook, cave wall po tablet warning lub dialog; przejście w dół z Cliff jest blokowane przed odkryciem. |
| Ojciec Miry i Kaela jako ta sama osoba | Niewdrożone / brak w aktualnym kodzie odczytanym | W aktualnych fragmentach są osobne opowieści o latarniku/rybaku i rodzinne wspomnienia, ale brak mechaniki grobu i połączenia fragmentów fotografii. |
| Grób i fragmenty fotografii | Niewdrożone | Nie znaleziono w aktualnym pliku. |
| Ukryte zakończenie wspólnej ucieczki trójki | Niewdrożone | `To conclude the story` ma zakończenia dla romansu Mira, Kael, triangle-collapse i samotne; brak wspólnego odejścia trójki. |
| Klątwa i jej rozwiązanie | Częściowe / brak pełnego rozwiązania | Są ostrzeżenia i teksty o zapominaniu; nie widać pełnej mechaniki przełamania klątwy. |
| NG+ reset relacji | Wdrożone w kodzie | Reset affection, attitude, romance, familiarity, warning, fulfilment, talk stage, progress, drain level i wybranych znaczników wyborów. |
| NG+ zachowuje umiejętności i wiedzę | Wdrożone przez brak resetu | Funkcja resetu nie zeruje skill levels, practice counters, translated flags ani memory flags. |
| NG+ zachowuje przedmioty NPC | Wdrożone przez brak resetu | Funkcja resetu nie przenosi ani nie usuwa przedmiotów z NPC. |
| NG+ przenosi NPC i gracza na start | Wdrożone | Mira → Cave, Kael → Beach, gracz → Beach. |
| NG+ samotne zakończenie | Wdrożone warunkowo | Jeśli triangle-collapse=false, second-playthrough=false i obie postacie unromanced, rozpoczyna drugie przejście. |
| NG+ po triangle collapse | Wyłączone przez aktualną kolejność warunków | `triangle-collapse` ma pierwszeństwo i nie uruchamia NG+. To konkretne zachowanie aktualnego kodu, nie zatwierdzone rozstrzygnięcie fabularne. |
| Testy Stage 2 | Niepotwierdzone | Testy są zapisane w pliku, ale nie ma dowodu wykonania po restarcie i poprawce. |
| Podwójna definicja `To conclude the story` | Wymaga kompilacji | Definicja występuje w Section 7 i ponownie w Section 16. Sprawdzić kompilatorem Inform 7. |

## 10. Otwarte pytania — nie rozstrzygać samodzielnie

1. Czy triangle collapse ma być terminalne, czy po samotnym odejściu również uruchamiać NG+?
2. Czy Mira i Kael mają tę samą matkę? Nie ustalono.
3. Jaka jest dokładna przyczyna klątwy i rola śmierci ojca?
4. Czy klątwa oddziałuje na fizyczny świat?
5. Jak dokładnie ma działać ukryte zakończenie trójki i jakie są jego warunki?
6. Jak ma wyglądać pełna topografia i hydrologia, w tym odrębne cieki przy Beach i Ruins oraz relacja Spring/Tidepools?
7. Jakie są dokładne położenie i funkcja domu rodzinnego oraz studni?
8. Co znajduje się w Vault i jaka jest nagroda za odkrycie?
9. Jaka jest nagroda za ukończenie ścieżki silver flute?
10. Czy Tier 4 Kaela w NG+ ma dodatkowe zachowanie?
11. Jak ma zachowywać się `learn ancient language`, gdy język jest już opanowany?
12. Czy mapa w NG+ ma jawnie poprawiać proporcje/kontury, czy tylko zachowywać postęp kartografii?
13. Czy dodatkowe wybory dialogowe mają być faktycznie konfigurowane w tabeli, a jeśli tak — w których tierach i przy jakich warunkach?
14. Czy definicje `To conclude the story` w dwóch sekcjach są akceptowane przez kompilator używanej wersji Inform 7?
15. Które testy aktualnego `main` zostały rzeczywiście wykonane i z jakimi wynikami?

## 11. Zalecana kolejność dalszego audytu (bez zmian kodu)

1. Uruchomić kompilację aktualnego `main/story.ni` w Inform 7 i zachować pełny raport błędów/ostrzeżeń.
2. Przeprowadzić testy rozmów osobno dla każdego NPC i każdego tieru, z czystym restartem między scenariuszami.
3. Zweryfikować dostępność i wybieralność wszystkich opcji, w tym powtórne wybory, opcje dodatkowe i przejście Tier 5 → Tier 6.
4. Przetestować cztery wspomnienia niezależnie, sprawdzając jednorazowość i zachowanie w NG+.
5. Przetestować NG+ osobno dla: samotnego odejścia, romansu Mira, romansu Kael, triangle collapse; sprawdzić zachowane/wyzerowane dane.
6. Zestawić topologię przejść z zatwierdzoną mapą koncepcyjną i oddzielnie zweryfikować hydrologię.
7. Dopiero po wynikach testów aktualizować dokumentację i proponować minimalne poprawki.

---
**Granica audytu:** ten dokument opisuje odzyskane ustalenia i statyczny przegląd bieżącego kodu. Nie wprowadza zmian do repozytorium, nie potwierdza kompilacji i nie uznaje zapisanych testów za wykonane.
