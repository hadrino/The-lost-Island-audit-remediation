# Walidator dokumentacji

Uruchamiaj z katalogu głównego repozytorium. Wystarczy Python 3 i Git. Walidator odczytuje pliki i wypisuje wynik na standardowe wyjście.

```powershell
python -B Tools/validate_documentation.py
python -B Tools/validate_documentation.py --json
python -B Tools/validate_documentation.py --strict
python -B -m unittest discover -s Tools -p test_validate_documentation.py -v
```

## Interpretacja

- `ERROR` oznacza brak wymaganego pliku, zmienioną sumę obrazu z inwentarza lub niezgodną deklarowaną liczbę.
- `WARN` wskazuje możliwą nieaktualność, nowy obraz, różnicę źródła, zmianę połączenia lokacji lub niedziałający link.
- `INFO` podaje kontekst, w tym historyczne identyfikatory i ograniczenia kontroli.
- Kod wyjścia 0 oznacza brak błędów. Kod 1 oznacza błędy lub ostrzeżenia przy `--strict`. Kod 2 oznacza, że walidacja nie mogła się zakończyć.

Obecne dokumenty mają znane ostrzeżenia dotyczące starszego inwentarza, identyfikatora źródła i opisu Tidepools. Wynik należy oceniać względem zakresu danego raportu.

## Zakres

Walidator porównuje pliki graficzne z CSV według nazwy i SHA-256, liczy pliki i duplikaty oraz sprawdza ich obecność w Git. Odczytuje tekst DOCX i porównuje skonfigurowane deklaracje z obliczonymi wartościami. Sprawdza identyfikator źródła Inform, proste deklaracje kierunków, wzorce odwołań graficznych i lokalne linki Markdown w katalogach wskazanych w konfiguracji.

Kontrole obejmują również zgodność CSV i JSON inwentarza oraz indeksów odzyskiwania, powiązania rozmów i załączników, liczniki raportu odzyskiwania, sumy plików w audycie wykorzystania grafik, ustawienia Glulx/Blorb i unikalność identyfikatorów rejestru audio. Planowane pliki audio mogą jeszcze nie istnieć.

Raporty historyczne są wskazywane jako materiały do przeglądu. Ich istnienie i spójność indeksów nie potwierdzają dawnych wniosków o fabule lub działaniu gry. Aktualność takich wniosków wymaga osobnego przeglądu źródła i testów rozgrywki.

Kontrola kierunków rozpoznaje proste deklaracje `is/are ... of the` oraz `below`. Nie interpretuje całej składni Inform, drzwi ani reguł ruchu. Wzorce graficzne są kontrolą statyczną. Ocena kompozycji ilustracji, akceptacji autora, spójności fabularnej i zewnętrznych materiałów wymaga przeglądu ręcznego.

## Konfiguracja

[documentation_validation.json](documentation_validation.json) określa źródło, katalogi grafik, inwentarz i zakres Markdown. W `claims` wzorzec z jedną grupą przechwytującą pobiera wartość z dokumentu i porównuje ją z metryką. `room_edges` zawiera oczekiwane bezpośrednie połączenia lokacji. `source_expectations` porównuje wskazany fragment dokumentu z wzorcem źródła.

`table_pairs` porównuje wskazane kolumny CSV i JSON. Sekcje `recovery`, `audio`, `asset_usage_csv` i `historical_reports` wskazują dodatkowe materiały.

Po zmianie formatu raportu zaktualizuj odpowiedni wzorzec i uruchom testy. Historycznych raportów nie trzeba przepisywać na bieżący stan. Zmiana wzorca lub oczekiwanej wartości powinna odzwierciedlać decyzję autora i zakres dokumentu.
