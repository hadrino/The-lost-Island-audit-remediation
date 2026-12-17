# Inwentaryzacja zasobów graficznych — The Lost Island

- Plików graficznych: **89** (odczytano: **89**; błędów: **0**).
- Rekurencyjnie przeskanowano `Assets/Portraits` i `Assets/Backgrounds`.
- Pliki niegraficzne pominięte: **1** (DOCX w katalogu Portraits).
- Łączny rozmiar: **174255922 B** (**166.183 MiB**).
- Pliki z kanałem alfa: **67**.
- Grupy identycznych duplikatów SHA-256: **21**; plików w tych grupach: **45**.
- Pary potencjalnych podobieństw wizualnych: **1**; ręczna weryfikacja jest potrzebna.

## Pliki według katalogu

| Katalog | Liczba |
|---|---:|
| Backgrounds | 22 |
| Portraits | 67 |

## Formaty rzeczywiste

| Format | Liczba |
|---|---:|
| JPEG | 22 |
| PNG | 67 |

## Rozdzielczości

| Rozdzielczość | Liczba |
|---|---:|
| 864x1152 | 65 |
| 1344x756 | 21 |
| 1024x1024 | 2 |
| 1024x576 | 1 |

## Najważniejsze obserwacje

- W `exact_duplicates.csv` zapisano ścieżki wszystkich plików z każdej grupy SHA-256.
- Porównanie wizualne używa 8×8 próbkowanej siatki luminancji; próg różnicy znaków wynosi 24. To przybliżony wskaźnik podobieństwa, nie rozstrzygnięcie o duplikacie.
- Przezroczystość sprawdzano przez próbkowanie siatki pikseli; rzadkie pojedyncze piksele mogą nie zostać wykryte.
- Rozmiar MB w CSV to bajty / 1 048 576 (MiB).
- Nieczytelne grafiki z przyczyną byłyby opisane w `inventory_errors.csv`.
