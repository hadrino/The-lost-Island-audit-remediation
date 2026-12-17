# The Lost Island — porównanie ustaleń z aktualnym main/story.ni

**Data:** 2026-12-17  
**Źródło kodu:** `hadrino/The-lost-Island---Git`, branch `main`, `The lost Island - Git.inform/Source/story.ni`  
**Metoda:** statyczny przegląd kodu pobranego z GitHub. Bez kompilacji i bez uruchamiania testów.

## Wynik ogólny

Kod `main` zawiera znaczną część mechanik z etapów Claude v7–v9 i Stage 2: relacje, sześć tierów, śledzenie wyborów, cztery wspomnienia, cztery umiejętności, Vault oraz drugie przejście. Nie oznacza to, że wszystkie te mechaniki są przetestowane.

Najważniejsze rozbieżności:
- Triangle collapse jest w aktualnym kodzie wyjątkiem przed NG+ i kończy się samotnie.
- Dodatkowe opcje dialogowe mają obsługę proceduralną, ale tabela nie zawiera skonfigurowanych wierszy z `extra choice = true`.
- Dwie definicje `To conclude the story` nadal występują w pliku; wymaga to kompilacji.
- Uzgodnione elementy fabularne: grób, fragmenty fotografii, ujawnienie wspólnego ojca oraz zakończenie trójki — nie występują w aktualnym kodzie.
- Geografia i hydrologia są zaimplementowane uproszczonym grafem lokacji; opis Spring jako zasilanego kanałem pływowym wymaga sprawdzenia względem wcześniejszych ustaleń.

## Statusy

- **Wdrożone** — kod zawiera mechanikę lub treść odpowiadającą ustaleniu.
- **Częściowe** — część wymagań jest obecna, ale nie pełna albo nieaktywna.
- **Niewdrożone** — nie znaleziono odpowiedniej implementacji.
- **Wymaga decyzji** — istnieje konflikt lub niezatwierdzone założenie.
- **Niepotwierdzone testami** — kod jest obecny, ale brak dowodu poprawnego działania.

| Obszar | Status | Obserwacja w `main` |
|---|---|---|
| Sześć tierów dla obu NPC | Wdrożone | `last stage` ustawiany na 6; menu i reakcje dla etapów 1–6. |
| Tier 1: cztery opcje | Wdrożone | Menu i reakcje obu postaci obsługują opcje 1–4. |
| Tiers 1–5 wymagają wszystkich dostępnych opcji | Wdrożone w logice; testy niepotwierdzone | `all available dialogue choices are complete`; progresja zależy od liczby wybranych dostępnych opcji. |
| Tier 6: jedna opcja wystarcza | Wdrożone | Tier 6 nie ma unfinished choices; pojedynczy wybór wywołuje zakończenie kroku dialogowego. |
| Dodatkowe wybory | Częściowe / brak aktywnych danych | Funkcje unlock/show istnieją; wszystkie widoczne wiersze tabeli mają `extra choice=false` i `choice text=--`. |
| Affection 0–10, rivalry na 6 i 8 | Wdrożone | Clamp do 10; drain rywala na progach 6 i 8. |
| Familiarity / nicknames | Wdrożone | Familiarity przy affection ≥4 i friendly; zwrot zależny od familiarity. |
| Confession od 8 | Wdrożone | Check wymaga affection co najmniej 8. |
| Triangle collapse | Wdrożone | Oboje unromanced, oboje affection ≥10; obie postacie hostile. |
| Triangle collapse → NG+ | Wymaga decyzji | `triangle-collapse` sprawdzany przed warunkiem NG+, więc ten wariant pozostaje samotnym zakończeniem. |
| Mira → Mirabel | Wdrożone | W Tier 1 przedstawia się jako Mira; w Tier 6 ujawnia Mirabel. |
| Kael nieznany z imienia na początku | Wdrożone w narracji/dialogu | Początkowo „the man”; przedstawia się w opcji Tier 1. |
| Wiedza o klątwie | Częściowe | Mira ujawnia klątwę w Tier 1, opcja 1; brak odrębnej flagi wiedzy gracza. |
| Cztery wspomnienia | Wdrożone | Amulet, sea glass, dividers, songbook; każda flaga ustawiana tylko raz. |
| Cztery umiejętności 0–3 | Wdrożone | Cartography, Glyph, Ancient Language, Music. |
| Vault gate | Wdrożone | Trzy umiejętności Miry na poziomie 3 ujawniają drzwi; fraza otwiera Vault. |
| Mapa rozwijana w NG+ | Częściowe | Charted rooms i counters istnieją i nie są resetowane; brak jawnej mechaniki korekty konturów/proporcji mapy. |
| Główna sieć lokacji | Częściowe | Większość nazwanych lokacji istnieje, ale graf przejść nie jest pełnym odwzorowaniem koncepcyjnej geografii. |
| Hydrologia Spring | Potencjalna rozbieżność | Spring jest osobną lokacją na południe od Tidepools, lecz opis wskazuje na zasilanie kanałem pływowym. |
| Ukryta Cove | Wdrożone | Odkrywanie przez logbook, tablet/cave wall i dialogi; zejście blokowane przed odkryciem. |
| Wspólny ojciec Miry i Kaela — twist | Niewdrożone | Brak grobu i mechanizmu połączenia dowodów w aktualnym kodzie. |
| Grób i fragmenty fotografii | Niewdrożone | Nie znaleziono. |
| Ukryte zakończenie trójki | Niewdrożone | Zakończenia obejmują romans z jedną postacią, samotne odejście i triangle collapse. |
| Przełamanie klątwy | Częściowe | Występują ostrzeżenia i teksty o zaniku pamięci; brak pełnej mechaniki rozwiązania. |
| NG+ reset relacji | Wdrożone w kodzie | Resetuje relacje, progress, talk stage, drain level i chosen flags w tabeli dialogowej. |
| NG+ zachowuje skills, memories, wiedzę | Wdrożone przez brak resetu | Funkcja resetu nie zeruje poziomów umiejętności, liczników praktyki, tłumaczeń ani memory flags. |
| NG+ zachowuje przedmioty NPC | Wdrożone przez brak resetu | Brak przenoszenia przedmiotów z NPC podczas resetu. |
| NG+ po samotnym odejściu | Wdrożone warunkowo | Gdy triangle-collapse=false, first cycle i obie postacie unromanced, uruchamia drugie przejście. |
| NG+ po triangle collapse | Wyłączone | Pierwsza gałąź `To conclude the story` rozstrzyga triangle collapse przed warunkiem NG+. |
| Stage 2 testy | Niepotwierdzone | Testy są zapisane, ale nie ma wyników uruchomienia po czystym restarcie. |
| Duplikat `To conclude the story` | Wymaga kompilacji | Definicja w Section 7 i ponowna definicja w Section 16. |

## Najważniejsze kwestie do rozstrzygnięcia

1. Czy triangle collapse ma uruchamiać NG+, czy ma być terminalne?
2. Czy dodatkowe opcje dialogowe są nadal wymagane? Jeśli tak, które i w jakich warunkach?
3. Czy obecna hydrologia Spring jest zgodna z decyzją o rozdzieleniu cieków wodnych?
4. Czy elementy fabularne dotyczące grobu, zdjęć, wspólnego ojca i zakończenia trójki mają być kolejnym etapem implementacji?
5. Czy dwie definicje `To conclude the story` kompilują się w używanej wersji Inform 7?

## Testy niezbędne przed uznaniem implementacji za poprawną

- Kompilacja `main/story.ni` w Inform 7.
- Osobne testy Tier 1–6 dla Miry i Kaela, z czystym restartem między scenariuszami.
- Test wyborów powtórnych, wszystkich dostępnych opcji i opcji dodatkowych.
- Test czterech wspomnień i zachowania flag po NG+.
- NG+ osobno dla samotnego odejścia, romansu Miry, romansu Kaela i triangle collapse.
- Kontrola zachowania inventory, przedmiotów NPC, umiejętności, tłumaczeń, liczników i pamięci.
