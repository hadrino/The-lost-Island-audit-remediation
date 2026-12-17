# 01 — Diagnostyka eksportu ChatGPT

## Zakres i metoda

Sprawdzono lokalny eksport w trybie tylko do odczytu. Pliki źródłowe nie były zmieniane. Wszystkie trzy pliki rozmów odczytano parserem JSON PowerShell `ConvertFrom-Json`; nie stwierdzono błędów składni JSON. Nazwy plików różnią się od przykładu w poleceniu: eksport używa `conversations-000.json` itd. (liczba mnoga).

## Pliki główne

| Plik | Rozmiar (bajty) | Liczba rozmów |
|---|---:|---:|
| conversations-000.json | 2 966 042 | 100 |
| conversations-001.json | 8 006 952 | 100 |
| conversations-002.json | 2 297 069 | 40 |
| **Razem** | **13 270 063** | **240** |

Każdy z tych plików zawiera tablicę obiektów rozmów. Łącznie wykryto 240 rozmów, 5 143 węzły mapowania, 4 903 węzły z wiadomością i 240 pustych węzłów. Węzły wiadomości: 1 865 od użytkownika i 3 038 od asystenta. Nie zaobserwowano osobnych autorów narzędzi w przeanalizowanym zbiorze.

## Struktura i kolejność

Obiekt rozmowy zawiera m.in. `id`, `conversation_id`, `title`, `create_time`, `update_time`, `current_node` i `mapping`. Dostępne są także flagi archiwizacji/przypięcia, model i ustawienia rozmowy.

`mapping` jest mapą identyfikatorów węzłów. Węzeł zawiera `id`, opcjonalny `message` i `parent`; `current_node` wskazuje bieżący węzeł. Wiadomość zawiera `id`, `author`, `create_time`, `content` i czasem `metadata`. Treść może mieć `content_type` i `parts`; znaleziono również pola `thoughts` i `source_analysis_msg_id`. Kolejność/relacje należy odtworzyć z grafu `parent`, znaczników czasu i bieżącego węzła, a nie z kolejności właściwości JSON. W 26 węzłach wykryto wielu potomków (maksymalnie 67), więc eksport zawiera alternatywne gałęzie; zachowanie wyłącznie liniowej ścieżki utraciłoby część historii.

Role wiadomości w tym eksporcie to `user` i `assistant`. Metadane wiadomości mogą obejmować m.in. `attachments`, `parent_id`, informacje o modelu, zadaniach asynchronicznych, wynikach wyszukiwania, obrazach i odwołaniach do treści. Załączniki wymagają osobnego mapowania do plików eksportu; samo występowanie mapy nazw nie potwierdza odzyskania ich zawartości.

## Pliki pomocnicze

| Plik | Rozmiar | Wynik inspekcji |
|---|---:|---|
| conversation_summaries.json | 1 087 B | Poprawny JSON; jeden wpis pod kluczem ID rozmowy, wartość tekstowa. Pomocny jako wskazówka, nie pełna historia. |
| conversation_asset_file_names.json | 7 725 B | Poprawny JSON; 118 mapowań identyfikatorów plików na nazwy. |
| sectioned_conversations.json | 2 B | Poprawny JSON, pustą tablica `[]`; nie dostarcza dodatkowych sekcji. |
| shared_conversations.json | 376 B | Poprawny JSON; dwa wpisy z ID i tytułami udostępnionych rozmów. |
| export_manifest.json | 38 897 B | Poprawny JSON; wersja 1, indeks plików eksportu. |
| ads.json | 66 B | Mały dodatkowy plik eksportu; nie jest plikiem rozmowy. |

Katalog zawiera 158 plików na najwyższym poziomie, w tym 144 pliki `.dat` oraz folder `sites`. Pliki `.dat` mogą zawierać zasoby binarne/załączniki. Ich obecność nie oznacza jeszcze, że da się jednoznacznie przypisać każdy zasób do rozmowy ani odczytać jego zawartość.

## Zakres dat i ograniczenia

Znaczniki czasu rozmów są liczbami Unix czasu. Zaobserwowany zakres `create_time` obejmuje 2023-07-28 do 2026-12-15. Należy zachować oryginalne wartości i dopiero dodatkowo prezentować daty przeliczone.

Najważniejsze ryzyka odzyskiwania: alternatywne gałęzie w grafie wiadomości; puste węzły; treści mieszane (tekst i obiekty/odwołania); potencjalne załączniki w metadanych i plikach `.dat`; a także fakt, że podsumowanie dotyczy tylko jednego ID i jest skrótem. Diagnostyka nie klasyfikuje rozmów projektowych ani nie ocenia kompletności zawartości plików binarnych.

## Status

To raport etapu diagnostycznego. Nie wyodrębniono jeszcze żadnej rozmowy do pakietu odzyskiwania.

