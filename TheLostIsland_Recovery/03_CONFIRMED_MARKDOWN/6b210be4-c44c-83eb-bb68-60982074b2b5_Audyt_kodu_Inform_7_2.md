# Audyt kodu Inform 7 (2)

- Conversation ID: `6b210be4-c44c-83eb-bb68-60982074b2b5`
- Source file: `conversations-001.json`
- Created (UTC): `2026-12-15T09:44:06Z`
- Updated (UTC): `2026-12-15T20:42:02Z`
- Current node: `529c1ddb-9f76-4e84-84d1-c7439fd8f130`
- Category: `PEWNA`

Węzły są wypisane w kolejności z mapowania źródłowego. Relacje `parent`/`children` zachowują rozgałęzienia; pustych węzłów nie pominięto.

## Węzeł strukturalny `d418d37f-c754-4f17-9adb-2b93665e840a` (bez wiadomości)

- Parent: ``
- Children: `74ac2c4a-abd5-4f97-a477-144e13acd73c`

## assistant — 2026-12-15T01:26:07Z

- Message ID: `74ac2c4a-abd5-4f97-a477-144e13acd73c`
- Node ID: `74ac2c4a-abd5-4f97-a477-144e13acd73c`
- Parent: `d418d37f-c754-4f17-9adb-2b93665e840a`
- Children: `0ed96cc3-ef86-4cf7-af13-71d02241df6d`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
W związku ze zmianami fabularnymi i mechanicznymi warto rozszerzyć listę grafik przede wszystkim o **przedmioty, wspomnienia, drugie przejście, tajemnicę rodzinną i nowe lokacje**.

Szczególnie ważne będą ilustracje, które pozwolą graczowi wizualnie zauważyć, że Mira i Kael zachowali przedmioty z pierwszego przejścia, mimo że nie pamiętają bohatera.

Poniższe uzupełnienie można dołączyć do obecnego briefu.

<WritingBlock id="83144" variant="document"># THE LOST ISLAND – UZUPEŁNIENIE BRIEFU GENEROWANIA GRAFIK

## 7. Dodatkowe warianty portretów – przedmioty NPC

W pierwszym przejściu bohater może przekazać NPC cztery ważne przedmioty. W drugim przejściu przedmioty pozostają przy swoich właścicielach.

Dlatego warto rozszerzyć system wariantów portretów.

### Mira

- `mira_front_dividers.png` – Mira z Brass Dividers.
- `mira_profile_dividers.png` – Mira z Brass Dividers w ujęciu profilowym.

### Kael

- `kael_front_songbook.png` – Kael z Worn Songbook.
- `kael_profile_songbook.png` – Kael z Worn Songbook w ujęciu profilowym.

Przedmioty powinny być widoczne naturalnie, np. trzymane w dłoniach lub umieszczone w sposób zgodny z charakterem portretu.

Nie zmieniać pozostałych elementów wyglądu postaci.

Warianty wyposażenia powinny być wykorzystywane warunkowo:
- Mira posiada Silver Amulet – wyświetla wariant z amuletem.
- Mira posiada Brass Dividers – wyświetla wariant z dividers.
- Kael posiada Green Sea Glass – wyświetla wariant z zielonym fragmentem szkła.
- Kael posiada Worn Songbook – wyświetla wariant z książką.

Jeżeli gra pozwala na posiadanie kilku przedmiotów jednocześnie, należy przewidzieć również odpowiednią logikę ich prezentacji. Nie należy jednak generować wszystkich kombinacji na zapas.

## 8. Dodatkowe warianty emocji

Drugie przejście wymaga nowych reakcji emocjonalnych. NPC nie pamiętają bohatera, ale jego słowa i zachowanie mogą wywoływać u nich dziwne odczucia.

### Mira

- `mira_surprised.png` – szczere zaskoczenie.
- `mira_suspicious.png` – nieufność wobec bohatera.
- `mira_confused.png` – dezorientacja.
- `mira_unsettled.png` – niepokój, poczucie, że coś jest nie tak.
- `mira_nostalgic.png` – melancholijne wspomnienie.

### Kael

- `kael_surprised.png` – zaskoczenie.
- `kael_skeptical.png` – sceptycyzm i niedowierzanie.
- `kael_confused.png` – dezorientacja.
- `kael_unsettled.png` – niepokój.
- `kael_nostalgic.png` – melancholia i tęsknota.

Warianty nie powinny zmieniać rysów twarzy. Różnić się mają przede wszystkim mimiką.

## 9. Ilustracje przedmiotów fabularnych

Warto przygotować osobne grafiki przedmiotów, które będą mogły pojawiać się w ekwipunku, podczas badania obiektów lub w scenach prezentów.

- `item_silver_amulet.png` – Silver Amulet.
- `item_green_seaglass.png` – Green Sea Glass.
- `item_brass_dividers.png` – Brass Dividers.
- `item_worn_songbook.png` – Worn Songbook.

Dodatkowo:

- `item_weathered_compass.png` – Weathered Compass.
- `item_torn_journal_page.png` – Torn Journal Page.
- `item_stone_tablet.png` – Stone Tablet.
- `item_glass_bottle.png` – Glass Bottle z manuskryptem.
- `item_reed_pipe.png` – Reed Pipe.
- `item_silver_flute.png` – Silver Flute.
- `item_clay_ocarina.png` – Clay Ocarina.
- `item_family_photo_fragment.png` – fragment fotografii rodzinnej.
- `item_complete_family_photo.png` – kompletna fotografia po połączeniu wszystkich fragmentów.

Przedmioty powinny być przedstawione na przezroczystym tle, bez dłoni i postaci, chyba że konkretna scena wymaga inaczej.

## 10. Sceny wspomnień związanych z prezentami

Wspomnienia odblokowywane po podarowaniu czterech przedmiotów mogą otrzymać osobne ilustracje.

Powinny wyglądać jak niepełne, ulotne wspomnienia, a nie realistyczne retrospekcje z dokładnie rozpoznawalnymi postaciami.

### Silver Amulet – Mira

`memory_amulet.png`

Ilustracja dłoni osoby zawieszającej srebrny amulet na szyi małej dziewczynki.

- Nie pokazywać twarzy osoby dorosłej.
- Nie ujawniać jej tożsamości.
- Skupić się na amulecie i geście.
- Delikatne, nieco zamglone oświetlenie.

### Green Sea Glass – Kael

`memory_seaglass.png`

Dziecięce dłonie zbierające kolorowe kawałki szkła na brzegu morza.

- Widoczne zielone fragmenty szkła.
- Możliwa obecność drugiej postaci dziecięcej, bez pokazywania twarzy.
- Atmosfera beztroskiego dzieciństwa.
- Nie przedstawiać Miry w sposób umożliwiający jej natychmiastowe rozpoznanie.

### Brass Dividers – Mira

`memory_dividers.png`

Wspomnienie nauki rysowania map.

- Dziecięca dłoń trzymająca Brass Dividers.
- Fragment starej mapy.
- Druga osoba może być widoczna jedynie jako niewyraźna sylwetka lub dłonie.
- Nie ujawniać jej tożsamości.

### Worn Songbook – Kael

`memory_songbook.png`

Wspomnienie muzyki z dzieciństwa.

- Otwarta książka z nutami.
- Instrument i dłonie grającej osoby.
- Nie pokazywać twarzy.
- Ciepła, nostalgiczna atmosfera.

Wszystkie cztery ilustracje powinny być utrzymane w stylu pierwszego portretu Miry. Można zastosować delikatne rozmycie lub subtelne rozświetlenie, ale nie zmieniać podstawowej estetyki gry.

## 11. Nowe tła lokacji

Obecna lista obejmuje sześć lokacji. Kod gry zawiera jednak więcej miejsc, które mogą otrzymać osobne tła.

Dodać:

- `bg_spring.png` – źródło, spokojne i naturalne miejsce ukryte wśród roślinności.
- `bg_wreck.png` – wrak statku, stare drewno, pozostałości wyposażenia.
- `bg_lighthouse.png` – wnętrze latarni morskiej.
- `bg_grove.png` – leśny gaj, miejsce występowania Songbird.
- `bg_ruins.png` – starożytne ruiny i kamienne konstrukcje.
- `bg_vault.png` – zamknięta, starożytna komnata.
- `bg_final_location.png` – ostatnia lokacja związana z tajemnicą wyspy.

### Dodatkowe elementy tła

Warto rozważyć osobne grafiki:
- `object_stone_door.png` – kamienne drzwi w Ruins.
- `object_iron_door.png` – żelazne drzwi prowadzące do Lighthouse.
- `object_songbird.png` – Songbird.
- `object_wooden_boat.png` – drewniana łódź w Cove.

Nie muszą to być osobne obrazy, jeśli łatwiej będzie umieścić te elementy bezpośrednio w tłach lokacji.

## 12. Tajemnica rodzinna – grafiki finałowe

To najważniejszy nowy zestaw ilustracji.

Nie należy generować go przed ustaleniem ostatecznej kompozycji fotografii.

### Grób

- `scene_family_grave.png` – grób odnaleziony w ostatniej lokacji.
- `object_grave_inscription.png` – zbliżenie inskrypcji z imieniem ojca.

Grób powinien wyglądać na stary i zapomniany. Nie umieszczać na nim informacji zdradzających rozwiązanie zagadki przed zbadaniem inskrypcji.

### Fotografia rodzinna

- `photo_fragment_01.png` – pierwszy fragment.
- `photo_fragment_02.png` – drugi fragment.
- `photo_fragment_03.png` – trzeci fragment.
- `photo_complete.png` – kompletna fotografia.

Liczbę fragmentów należy dopasować do mechaniki gry.

**Ważne ograniczenie fabularne:** wiadomo, że ojciec Kaela i ojciec Miry to ta sama osoba, ale nie ustalono, czy oboje mają tę samą matkę. Nie projektować kompozycji fotografii, która rozstrzyga tę kwestię bez decyzji autora.

Kompletna fotografia powinna przedstawiać rodzinę w sposób pozwalający zrozumieć prawdę o wspólnym ojcu, ale bez dopowiadania nieustalonych elementów historii.

### Przełamanie klątwy

- `scene_curse_breaking.png` – moment przełamania klątwy.
- `scene_island_liberated.png` – wyspa po przełamaniu klątwy.

Sceny powinny podkreślać emocjonalne znaczenie odkrycia i zakończenia historii, a nie przypominać efektownej sceny walki.

## 13. Rozszerzenie scen fabularnych

Do obecnych czterech scen można dodać:

- `scene_mira_remembers.png` – Mira reaguje na wspomnienie związane z amuletem.
- `scene_kael_remembers.png` – Kael reaguje na wspomnienie związane z sea glass.
- `scene_second_arrival.png` – początek drugiego przejścia.
- `scene_mira_kael_reunion.png` – bohater spotyka ponownie Mirę i Kaela, którzy go nie pamiętają.
- `scene_family_revelation.png` – bohater, Mira i Kael oglądają kompletną fotografię.
- `scene_final_departure.png` – wspólne opuszczenie wyspy.

Sceny powinny być projektowane dopiero po zatwierdzeniu wzorcowych postaci.

## 14. Nowa kolejność generowania

Zalecana kolejność po rozszerzeniu projektu:

1. Wzorcowy portret Miry.
2. Wzorcowy portret Kaela.
3. Zatwierdzenie wyglądu obu postaci.
4. Podstawowe perspektywy i pełne sylwetki.
5. Warianty wyposażenia wszystkich czterech przedmiotów.
6. Podstawowe warianty emocji.
7. Dodatkowe emocje drugiego przejścia.
8. Grafiki czterech przedmiotów prezentowych.
9. Pozostałe przedmioty fabularne.
10. Tła wszystkich lokacji.
11. Cztery ilustracje wspomnień.
12. Grób i inskrypcja.
13. Fragmenty i kompletna fotografia.
14. Sceny drugiego przejścia.
15. Sceny finałowe.

## 15. Zasady spójności dodatkowych grafik

- Wszystkie grafiki postaci muszą bazować na zatwierdzonych wzorcach Miry i Kaela.
- Nie generować nowych interpretacji ich wyglądu.
- Wspomnienia mają być niepełne i nie mogą zdradzać tożsamości postaci.
- Przedmioty muszą zachować spójny wygląd we wszystkich ujęciach.
- Fotografia rodzinna musi być spójna z wyglądem postaci i ustaloną historią.
- Nie ujawniać rodzinnego twistu w grafikach pojawiających się przed finałem.
- Tła lokacji nie mogą zawierać przypadkowych postaci.
- Nie generować wszystkich scen jednocześnie.
- Każdy etap wymaga zatwierdzenia przed rozpoczęciem następnego.

</WritingBlock>

## Co szczególnie polecam

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="fantasy hand painted silver amulet on dark neutral background fantasy game item illustration" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **1. Osobne grafiki czterech prezentów**

      Silver Amulet, Green Sea Glass, Brass Dividers i Worn Songbook są ważne zarówno dla mechaniki, jak i dla fabuły. Warto mieć ich niezależne ilustracje.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="soft painterly fantasy nostalgic childhood memory hands collecting sea glass beach atmospheric illustration" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **2. Cztery ilustracje wspomnień**

      To dobry sposób na wizualne odróżnienie drugiego przejścia. Wspomnienia mogą być prezentowane jako krótkie retrospekcje.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="ancient overgrown fantasy island family grave weathered stone tomb painterly fantasy environment" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **3. Grób i fotografia**

      To kluczowe obrazy całej historii. Ich wygląd warto zaprojektować dopiero po ustaleniu szczegółów finału.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="painterly fantasy ancient island lighthouse interior abandoned atmospheric environment concept art" aspectRatio="1:1" maxWidth="104px"/>
    <box flex="1" gap={1}>
      **4. Brakujące tła lokacji**

      Szczególnie Lighthouse, Ruins, Wreck i Vault. Są istotne dla eksploracji i rozmieszczenia nowych przedmiotów.
    </box>
  </row>
</box>

**Jedna istotna uwaga techniczna:** dla portretów i sylwetek z przezroczystym tłem należy generować PNG z alfą. Natomiast grafiki wspomnień, scen fabularnych i tła lokacji powinny mieć normalne tło. Nie należy wymuszać przezroczystości na wszystkich  ilustracjach.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"hidden"}],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","branching_from_conversation_title":"Audyt kodu Inform 7 (1)"}
```

## user — 2026-12-15T09:44:14Z

- Message ID: `0ed96cc3-ef86-4cf7-af13-71d02241df6d`
- Node ID: `0ed96cc3-ef86-4cf7-af13-71d02241df6d`
- Parent: `74ac2c4a-abd5-4f97-a477-144e13acd73c`
- Children: `3dc4e2e3-5d86-4f4a-8672-bebfb9b5a2b7`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
"The Lost Island" by Adri

[ =====================================================
  PART A - GENERIC RULES (work for ANY person)
  PART B - CONTENT (world and per-character texts)
  PART C - DEBUG AND TESTS

  HOW RELATIONSHIPS WORK
  - Each character has six dialogue tiers. A tier opens only when its
	condition is met (see "tier is open for" in Part A).
  - Affection goes from 0 to 10. When one character passes 6 and then 8,
	the other character loses 1 point each time (rivalry).
  - Confession needs affection 8. The rival then becomes indifferent
	(affection below 6) or hostile (affection 6 or more).
  - If BOTH characters reach 10 before any confession, the love triangle
	collapses: both turn hostile, no romance and no final tier are possible,
	and the only ending left is the lonely one.
  ===================================================== ]

Part A - Generic rules

Section 1 - Relationship data

Attitude is a kind of value. The attitudes are friendly, indifferent and hostile.

A person has an attitude.
A person can be romanced or unromanced. A person is usually unromanced.
A person can be familiar or unfamiliar. A person is usually unfamiliar.
A person can be warned or unwarned. A person is usually unwarned.
A person can be fulfilled or unfulfilled. A person is usually unfulfilled.
A person has a number called affection.
A person has a number called talk stage.
A person has a number called progress.
A person has a number called last stage.
A person has a number called drain level.
A person has a thing called favorite gift.
A person has some text called nickname.
A person has some text called affectionate nickname.

The talk partner is a person that varies. The talk partner is Mira.

Tablet-read is a truth state that varies. Tablet-read is false.
Logbook-read is a truth state that varies. Logbook-read is false.
Cove-found is a truth state that varies. Cove-found is false.
Compass-found is a truth state that varies. Compass-found is false.
Page-found is a truth state that varies. Page-found is false.
Triangle-collapse is a truth state that varies. Triangle-collapse is false.
Final-warning-given is a truth state that varies. Final-warning-given is false.

Cartography-level is a number that varies. Cartography-level is 0.
Glyph-level is a number that varies. Glyph-level is 0.
Ancient-level is a number that varies. Ancient-level is 0.
Music-level is a number that varies. Music-level is 0.
Rooms-charted is a number that varies. Rooms-charted is 0.
Glyphs-read is a number that varies. Glyphs-read is 0.
Translations-done is a number that varies. Translations-done is 0.

Manuscript-found is a truth state that varies. Manuscript-found is false.
Manuscript-shown is a truth state that varies. Manuscript-shown is false.
Ancient-phrase-known is a truth state that varies. Ancient-phrase-known is false.
Ruins-door-revealed is a truth state that varies. Ruins-door-revealed is false.
Vault-open is a truth state that varies. Vault-open is false.
Tune-menu-open is a truth state that varies. Tune-menu-open is false.
Dividers-delivered is a truth state that varies. Dividers-delivered is false.
Dividers-returned is a truth state that varies. Dividers-returned is false.
Songbook-returned is a truth state that varies. Songbook-returned is false.
Tablet-translated is a truth state that varies. Tablet-translated is false.
Wall-translated is a truth state that varies. Wall-translated is false.
Logbook-translated is a truth state that varies. Logbook-translated is false.
Manuscript-translated is a truth state that varies. Manuscript-translated is false.

[ Memory flags: unlocked once, never reset between playthroughs. ]
The amulet-memory-unlocked is a truth state that varies.
The sea-glass-memory-unlocked is a truth state that varies.
The dividers-memory-unlocked is a truth state that varies.
The songbook-memory-unlocked is a truth state that varies.

An instrument is a kind of thing.
A thing has a number called difficulty.
A thing has a number called correct tune.
The tune instrument is a thing that varies.

A room can be charted or uncharted. A room is usually uncharted.
A room can be carved or bare. A room is usually bare.
A room can be deciphered or undeciphered. A room is usually undeciphered.

To decide which person is the rival of (P - a person):
	if P is Mira:
		decide on Kael;
	otherwise:
		decide on Mira.

To reveal the hidden path:
	now cove-found is true.

Section 2 - Affection, rivalry and the love triangle

To raise affection of (P - a person) by (N - a number):
	let R be the rival of P;
	increase the affection of P by N;
	if the affection of P is greater than 10:
		now the affection of P is 10;
	if P is unromanced:
		if the affection of P is at least 6 and the drain level of P is less than 1:
			now the drain level of P is 1;
			drain R because of P;
		if the affection of P is at least 8 and the drain level of P is less than 2:
			now the drain level of P is 2;
			drain R because of P;
	settle the love triangle.

To drain (R - a person) because of (P - a person):
	if R is unromanced and the affection of R is greater than 0:
		decrease the affection of R by 1;
		if R is unwarned:
			now R is warned;
			say "[paragraph break][R] glances your way and says nothing. Something between you has cooled a little."

To settle the love triangle:
	if triangle-collapse is false and Mira is unromanced and Kael is unromanced:
		if the affection of Mira is at least 10 and the affection of Kael is at least 10:
			now triangle-collapse is true;
			now the attitude of Mira is hostile;
			now the attitude of Kael is hostile;
			say "[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.";
		otherwise:
			let H be the affection of Mira;
			if the affection of Kael is greater than H:
				now H is the affection of Kael;
			if H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:
				now final-warning-given is true;
				say "[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time."

To update familiarity of (P - a person):
	if P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:
		now P is familiar;
		say "[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]".

To say address of (P - a person):
	if P is familiar:
		say "[affectionate nickname of P]";
	otherwise:
		say "[nickname of P]".

Section 3 - Dialogue tiers and their unlock conditions

To decide whether tier (N - a number) is open for (P - a person):
	if the attitude of P is not friendly:
		decide no;
	if N is greater than the last stage of P:
		decide no;
	if P is Mira:
		if N is 3 and tablet-read is false:
			decide no;
		if N is 4 and page-found is false:
			decide no;
		if N is 5 and Kael is unfamiliar:
			decide no;
		if N is 6 and Mira is unromanced:
			decide no;
	otherwise:
		if N is 4 and compass-found is false:
			decide no;
		if N is 5 and Mira is unfamiliar:
			decide no;
		if N is 6 and Kael is unromanced:
			decide no;
	decide yes.

Section 4 - Talking (numbered choices, chained menus)

Chatting is an action applying to one thing.
Understand "talk to [someone]" as chatting.
Understand "chat with [someone]" as chatting.
Understand "speak to [someone]" as chatting.

Picking is an action applying to one number.
Understand "[number]" as picking.

Check chatting when the noun is yourself:
	say "You mutter something to yourself. It does not help." instead.

Check chatting when the talk stage of the talk partner is not 0:
	say "[The talk partner] is waiting for your answer. Type the number of your choice." instead.

[ A talk starts at the next unfinished tier if it is open. ]
Carry out chatting:
	now the talk partner is the noun;
	let T be the progress of the noun plus 1;
	if tier T is open for the noun:
		now the talk stage of the noun is T;
	otherwise:
		now the talk stage of the noun is 0.

Report chatting:
	if the talk stage of the noun is not 0:
		show the menu for the noun;
	otherwise:
		show the idle line for the noun.

Before going when the talk stage of the talk partner is not 0:
	say "You can't just walk away mid-conversation. Type the number of your choice." instead.

Check picking when the talk stage of the talk partner is 0 and tune-menu-open is false:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

[ Runs after the reaction text from part B. It records the finished tier and moves on
  to the next one if its condition is met, otherwise it ends the conversation. ]
To finish the dialogue step:
	now the progress of the talk partner is the talk stage of the talk partner;
	update familiarity of the talk partner;
	let T be the progress of the talk partner plus 1;
	if tier T is open for the talk partner:
		now the talk stage of the talk partner is T;
		say "[paragraph break]";
		show the menu for the talk partner;
	otherwise:
		now the talk stage of the talk partner is 0;
		say "[paragraph break]";
		show the farewell for the talk partner.

Last carry out picking rule:
	if tune-menu-open is true:
		now tune-menu-open is false;
	otherwise:
		finish the dialogue step.

Section 5 - Gifts

Instead of giving something to someone when the attitude of the second noun is not friendly:
	say "[The second noun] does not seem interested in anything you have to offer." instead.

Instead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:
	move the noun to the second noun;
	raise affection of the second noun by 2;
	show the gift reaction for the second noun;
	update familiarity of the second noun.

Section 6 - Confession (the point of no return)

Confessing is an action applying to one thing.
Understand "confess to [someone]" as confessing.
Understand "confess my love to [someone]" as confessing.

Check confessing when the noun is yourself:
	say "That would be a very short conversation." instead.

Check confessing when the noun is romanced:
	say "You have already told [the noun] how you feel." instead.

Check confessing when the attitude of the noun is not friendly:
	say "[The noun] will not even look at you." instead.

Check confessing when the affection of the noun is less than 8:
	say "It is too soon. [The noun] would not understand." instead.

[ The rival reacts: hostile if they were already close, indifferent otherwise. ]
Carry out confessing:
	now the noun is romanced;
	let R be the rival of the noun;
	if the affection of R is at least 6:
		now the attitude of R is hostile;
	otherwise:
		now the attitude of R is indifferent.

Section 7 - Leaving the island (the player chooses when)

Departing is an action applying to nothing.
Understand "sail away" or "sail" or "row away" or "depart" or "leave the island" as departing.

Check departing when the player is not in the Cove:
	say "You would need a boat for that. Perhaps there is one somewhere along the coast." instead.

Check departing when the talk stage of the talk partner is not 0:
	say "Finish the conversation first. Type the number of your choice." instead.

Carry out departing:
	say "This is it. Once you sail, you will not come back. Leave the island for good? ";
	if the player consents:
		conclude the story;
	otherwise:
		say "You step back from the boat. There is still time."

To conclude the story:
	if triangle-collapse is true:
		end the story saying "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if Mira is romanced:
		if Mira is fulfilled:
			end the story finally saying "Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.";
		otherwise:
			end the story finally saying "You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.";
	otherwise if Kael is romanced:
		if Kael is fulfilled:
			end the story finally saying "Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.";
		otherwise:
			end the story finally saying "You and Kael sail away at dawn, his music carrying across the water.";
	otherwise:
		if tablet-read is true or logbook-read is true:
			end the story saying "You leave the island alone, carrying its warning. You will never forget it.";
		otherwise:
			end the story saying "You leave the island alone, and forget it by morning."

Part B - Content

Section 8 - World

The Beach is a room. "You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west."
The Cave is north of the Beach. "The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north."
The Shrine is north of the Cave. "Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls."
The Cliff is east of the Beach. "Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut."
The Cove is below the Cliff. "A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY."
The Tidepools are south of the Beach. "Shallow pools glitter between black rocks. A narrow channel winds on to the south."
The Spring is south of the Tidepools. "A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea."
The Wreck is west of the Beach. "The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck."
The Lighthouse is a room. "The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window."

The iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.
The brass key unlocks the iron door.

Instead of going down when the player is in the Cliff and cove-found is false:
	say "The cliff drops away in sheer rock. You see no way down."

The silver amulet is in the Shrine. "A silver amulet glints in the moss at the foot of the largest stone."
The description of the silver amulet is "A tarnished amulet engraved with the same symbols you saw in the cave."

The sea-glass shard is in the Tidepools. "A shard of green sea-glass catches the light."
The description of the sea-glass shard is "Smooth and green, worn round by the waves."

The weathered compass is in the Spring. "A weathered compass lies half-buried in the sand beneath the water."
The description of the weathered compass is "Scratched initials are worn into the brass back. The needle still swings toward the sea."

Carry out taking the weathered compass:
	now compass-found is true.

The rusted chest is a closed openable container in the Wreck. It is fixed in place.
The brass key is in the rusted chest.
The description of the brass key is "A small brass key, green at the edges."

The writing desk is a supporter in the Lighthouse. It is fixed in place.
The torn journal page is on the writing desk. "A torn journal page lies on the desk."
The description of the torn journal page is "A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast."

Carry out taking the torn journal page:
	now page-found is true.

The logbook is on the writing desk. It is fixed in place.
The description of the logbook is "The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'"

Carry out examining the logbook:
	now logbook-read is true;
	reveal the hidden path.

The stone tablet is in the Shrine. It is fixed in place.
The description of the stone tablet is "You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret."

Carry out examining the stone tablet:
	now tablet-read is true.

The cave wall is in the Cave. It is scenery.
Understand "symbols" or "carvings" or "wall" or "walls" as the cave wall.

Instead of examining the cave wall:
	if tablet-read is true:
		if cove-found is false:
			reveal the hidden path;
			say "With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.";
		otherwise:
			say "The spiral still points east, toward the cliff and the hidden path below it.";
	otherwise:
		say "Spirals and wavy lines wind across the stone. They mean nothing to you yet.";
	translate the cave wall.

The wooden boat is in the Cove. It is scenery.
The description of the wooden boat is "A small wooden boat, patched but sound. Its oars are neatly stowed."

Instead of giving the weathered compass to Kael:
	say "Better to tell Kael where you found it first. Try talking to him."

Instead of giving the torn journal page to Mira:
	say "Mira should hear where you found it first. Try talking to her."

Mira is a woman in the Cave.
The description of Mira is "A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
The description of Kael is "A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax."

When play begins:
	now the favorite gift of Mira is the silver amulet;
	now the favorite gift of Kael is the sea-glass shard;
	now the last stage of Mira is 6;
	now the last stage of Kael is 6;
	now the nickname of Mira is "stranger";
	now the affectionate nickname of Mira is "wanderer";
	now the nickname of Kael is "castaway";
	now the affectionate nickname of Kael is "little tide";
	say "You wake up on a beach with no memory of how you got here.[paragraph break]".

Section 9 - Menus (one phrase for all characters)

To show the menu for (P - a person):
	if P is Mira:
		if the talk stage of Mira is 1:
			say "Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.";
		otherwise if the talk stage of Mira is 2:
			say "Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.";
		otherwise if the talk stage of Mira is 3:
			say "Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.";
		otherwise if the talk stage of Mira is 4:
			say "Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.";
		otherwise if the talk stage of Mira is 5:
			say "Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.";
		otherwise if the talk stage of Mira is 6:
			say "Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.";
	otherwise if P is Kael:
		if the talk stage of Kael is 1:
			say "Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.";
		otherwise if the talk stage of Kael is 2:
			say "Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.";
		otherwise if the talk stage of Kael is 3:
			say "Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.";
		otherwise if the talk stage of Kael is 4:
			say "Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.";
		otherwise if the talk stage of Kael is 5:
			say "Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.";
		otherwise if the talk stage of Kael is 6:
			say "Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time."

Section 10 - Idle lines, farewells, hints and reactions to gifts

To show the idle line for (P - a person):
	if the attitude of P is hostile:
		show the cold shoulder for P;
	otherwise if the attitude of P is indifferent:
		show the distant line for P;
	otherwise if P is Mira:
		if Mira is fulfilled:
			say "Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'";
		otherwise:
			say "Mira smiles. 'I think we've said everything for now.'";
			show the waiting hint for Mira;
			if the affection of Mira is at least 8 and Mira is unromanced:
				say " Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)";
		show the teaching hint for Mira;
	otherwise if P is Kael:
		if Kael is fulfilled:
			say "Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'";
		otherwise:
			say "Kael grins. 'Come find me when you have a new story, [address of Kael].'";
			show the waiting hint for Kael;
			if the affection of Kael is at least 8 and Kael is unromanced:
				say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)";
		show the teaching hint for Kael.

To show the cold shoulder for (P - a person):
	if P is Mira:
		say "Mira does not look up from the wall. 'We have nothing more to say to each other.'";
	otherwise if P is Kael:
		say "Kael turns his back and plays a harsh, broken chord."

To show the distant line for (P - a person):
	if P is Mira:
		say "Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.";
	otherwise if P is Kael:
		say "Kael nods without breaking his melody. 'Castaway,' he says, and nothing more."

To show the farewell for (P - a person):
	if the attitude of P is hostile:
		show the cold shoulder for P;
	otherwise if the attitude of P is indifferent:
		show the distant line for P;
	otherwise if P is Mira:
		if the affection of Mira is at least 4:
			say "Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.";
		otherwise:
			say "Mira turns back to the wall and does not look at you again.";
		show the waiting hint for Mira;
	otherwise if P is Kael:
		say "Kael returns to his instrument, and a soft melody drifts across the beach.";
		show the waiting hint for Kael.

[ Tells the player what a locked tier is waiting for. ]
To show the waiting hint for (P - a person):
	let T be the progress of P plus 1;
	if P is Mira:
		if T is 3:
			say " 'I wonder what is written on that tablet in the shrine,' she murmurs.";
		otherwise if T is 4:
			say " 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'";
		otherwise if T is 5:
			say " She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'";
	otherwise if P is Kael:
		if T is 4:
			say " 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'";
		otherwise if T is 5:
			say " He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'"

[ One-time memories unlocked by gifts. ]
To recall the amulet memory:
	if amulet-memory-unlocked is false:
		now amulet-memory-unlocked is true;
		say "[paragraph break]Mira turns the silver amulet over in her fingers. For a moment, her expression changes. 'Someone once fastened something like this around my neck,' she says quietly. 'I remember the warmth of their hands. Not the face, though. That part is gone.'"

To recall the sea-glass memory:
	if sea-glass-memory-unlocked is false:
		now sea-glass-memory-unlocked is true;
		say "[paragraph break]Kael rolls the green shard between his fingers. His gaze drifts towards the sea. 'I used to collect pieces like this with someone,' he says. 'There was a little girl who always chose the green ones. I can almost hear her laughing.' He shakes his head. 'Strange. I cannot remember her face.'"

To recall the dividers memory:
	if dividers-memory-unlocked is false:
		now dividers-memory-unlocked is true;
		say "[paragraph break]Mira studies the brass dividers. 'I remember learning to draw maps when I was very young,' she says. 'Someone showed me how to measure distances and draw coastlines. I can still remember the feeling of trying to make every line perfect.' She pauses, then smiles faintly. 'I wish I could remember more.'"

To recall the songbook memory:
	if songbook-memory-unlocked is false:
		now songbook-memory-unlocked is true;
		say "[paragraph break]Kael turns the pages slowly. A few notes escape his lips before he realises he is humming. 'I know this melody,' he whispers. 'I heard it when I was little. Someone used to play it...' He falls silent, trying to catch the memory. 'I cannot remember who, or where.'"

To show the gift reaction for (P - a person):
	if P is Mira:
		say "Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'";
		recall the amulet memory;
	otherwise if P is Kael:
		say "Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'";
		recall the sea-glass memory.

To show the rival reaction for (P - a person):
	let R be the rival of P;
	if the attitude of R is hostile:
		say "[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.";
	otherwise:
		say "[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again."

Section 11 - Mira's reactions

Carry out picking when the talk partner is Mira and the talk stage of Mira is 1:
	if the number understood is 1:
		say "'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'";
		raise affection of Mira by 1;
	otherwise if the number understood is 2:
		say "She smiles, caught off guard. 'Nobody ever notices.'";
		raise affection of Mira by 2;
	otherwise:
		say "She shrugs and turns back to the wall.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 2:
	if the number understood is 1:
		say "'Really?' She hands you a piece of charcoal. 'Start with the left column.'";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "'I was a cartographer,' she says. 'I think. It is hard to remember.'";
		raise affection of Mira by 1;
	otherwise:
		say "'Funny,' she says flatly.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 3:
	if the number understood is 1:
		say "She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.";
		decrease the affection of Mira by 1;
	otherwise:
		say "'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'";
		raise affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 4:
	if the number understood is 1:
		say "'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'";
		raise affection of Mira by 3;
		reveal the hidden path;
	otherwise if the number understood is 2:
		say "'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.";
		raise affection of Mira by 2;
		reveal the hidden path;
	otherwise:
		say "Her face closes like a door. 'Then keep your secrets.'";
		decrease the affection of Mira by 2.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 5:
	if the number understood is 1:
		say "'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'";
		raise affection of Mira by 3;
	otherwise:
		say "'Of course,' she says coldly. 'It is none of my business.'";
		decrease the affection of Mira by 2.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 6:
	if the number understood is 1:
		say "'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'";
		now Mira is fulfilled;
	otherwise if the number understood is 2:
		say "'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'";
		now Mira is fulfilled;
	otherwise:
		say "She nods, though something dims behind her eyes. 'I understand. I will wait.'"

Report confessing when the noun is Mira:
	say "Mira takes your hand. 'I feel the same, [address of Mira],' she says.";
	show the rival reaction for Mira.

Section 12 - Kael's reactions

Carry out picking when the talk partner is Kael and the talk stage of Kael is 1:
	if the number understood is 1:
		say "'Then we have something in common,' he says, and the grin softens.";
		raise affection of Kael by 1;
	otherwise if the number understood is 2:
		say "He laughs, surprised and pleased. 'Most people just ask me to stop.'";
		raise affection of Kael by 2;
	otherwise:
		say "He shrugs and strums something low and mournful.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 2:
	if the number understood is 1:
		say "He places your fingers on the strings. 'Slowly. Let the sound find you.'";
		raise affection of Kael by 2;
	otherwise if the number understood is 2:
		say "'It was my father's,' he says. 'It points to the sea when I am lost.'";
		raise affection of Kael by 1;
	otherwise:
		say "His golden eyes narrow. 'Careful what you say on my beach.'";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 3:
	if the number understood is 1:
		say "He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'";
		raise affection of Kael by 2;
		reveal the hidden path;
	otherwise if the number understood is 2:
		say "'Fair enough,' he says. 'The tide will wait.'";
		raise affection of Kael by 1;
	otherwise:
		say "He nods slowly, hiding something behind the smile. 'Of course.'";
		decrease the affection of Kael by 2.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 4:
	if the number understood is 1:
		if the player carries the weathered compass:
			move the weathered compass to Kael;
			say "Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'";
			raise affection of Kael by 3;
		otherwise:
			say "'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'";
			raise affection of Kael by 1;
	otherwise if the number understood is 2:
		say "'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'";
		raise affection of Kael by 2;
	otherwise:
		say "His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.";
		decrease the affection of Kael by 2.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 5:
	if the number understood is 1:
		say "'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'";
		raise affection of Kael by 2;
	otherwise if the number understood is 2:
		say "He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.";
		raise affection of Kael by 3;
	otherwise:
		say "His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 6:
	if the number understood is 1:
		say "He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.";
		now Kael is fulfilled;
	otherwise if the number understood is 2:
		say "You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.";
		now Kael is fulfilled;
	otherwise:
		say "He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished."

Report confessing when the noun is Kael:
	say "Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.";
	show the rival reaction for Kael.

Section 13 - Lessons, skills and practice

[ Skills are taught once affection reaches 6.
  Mira teaches cartography, glyph reading and the ancient language.
  Kael teaches music (clay ocarina, reed pipe, silver flute).
  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]

Learning is an action applying to one topic.
Understand "learn [text]" as learning.
Understand "study [text]" as learning.

Carry out learning:
	if the player's command includes "cartography" or the player's command includes "map" or the player's command includes "maps":
		run the cartography lesson;
	otherwise if the player's command includes "glyph" or the player's command includes "glyphs" or the player's command includes "signs":
		run the glyph lesson;
	otherwise if the player's command includes "ancient" or the player's command includes "language" or the player's command includes "tongue":
		run the ancient lesson;
	otherwise if the player's command includes "music" or the player's command includes "ocarina" or the player's command includes "pipe" or the player's command includes "flute" or the player's command includes "instrument":
		run the music lesson;
	otherwise:
		say "You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you."

To run the cartography lesson:
	if Mira is not in the location:
		say "Only Mira can teach you cartography, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if cartography-level is 0:
		now cartography-level is 1;
		say "Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'";
	otherwise if cartography-level is 1:
		if rooms-charted is less than 4:
			say "'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 2;
			say "Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'";
	otherwise if cartography-level is 2:
		if rooms-charted is less than 8:
			say "'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 3;
			say "Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about maps."

To run the glyph lesson:
	if Mira is not in the location:
		say "Only Mira can teach you to read the old signs, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if glyph-level is 0:
		now glyph-level is 1;
		say "Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'";
	otherwise if glyph-level is 1:
		if glyphs-read is less than 2:
			say "'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 2;
			say "Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'";
	otherwise if glyph-level is 2:
		if glyphs-read is less than 4:
			say "'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 3;
			say "Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the signs."

To run the ancient lesson:
	if Mira is not in the location:
		say "Only Mira can teach you the ancient language, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if manuscript-shown is false:
		say "'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'";
	otherwise if ancient-level is 0:
		now ancient-level is 1;
		say "'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'";
	otherwise if ancient-level is 1:
		if translations-done is less than 2:
			say "'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)";
		otherwise:
			now ancient-level is 2;
			say "Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'";
	otherwise if ancient-level is 2:
		if translations-done is less than 4:
			say "'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)";
		otherwise:
			now ancient-level is 3;
			say "'Perfect,' Mira breathes. 'You speak it as the keepers did.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the old tongue."

To run the music lesson:
	if Kael is not in the location:
		say "Only Kael can teach you to play, and he is not here.";
	otherwise if the attitude of Kael is not friendly:
		say "Kael will not teach you anything right now.";
	otherwise if the affection of Kael is less than 6:
		say "'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'";
	otherwise if music-level is 0:
		if the player carries the clay ocarina:
			now music-level is 1;
			say "Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'";
		otherwise:
			say "'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'";
	otherwise if music-level is 1:
		if the player carries the reed pipe:
			now music-level is 2;
			say "He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.";
		otherwise:
			say "'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'";
	otherwise if music-level is 2:
		if the player carries the silver flute:
			now music-level is 3;
			say "Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.";
		otherwise:
			say "'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'";
	otherwise:
		say "'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'"

To settle the ruins door:
	if cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:
		now ruins-door-revealed is true;
		move the stone door to the Ruins;
		say "[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look."

To show the teaching hint for (P - a person):
	if P is Mira and the affection of Mira is at least 6:
		if cartography-level is less than 3 or glyph-level is less than 3:
			say " 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)";
		if manuscript-shown is true and ancient-level is less than 3:
			say " (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)";
	otherwise if P is Kael and the affection of Kael is at least 6:
		if music-level is less than 3:
			say " 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)";
		if Kael carries the glass bottle and the affection of Kael is at least 7:
			say " His hand rests on the glass bottle at his belt, as if he were deciding something."

Checking skills is an action out of world.
Understand "skills" as checking skills.

Carry out checking skills:
	say "Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done]."

Section 14 - Practising the skills

Charting is an action applying to nothing.
Understand "draw map" or "chart" or "chart area" or "map area" as charting.

Check charting when cartography-level is 0:
	say "You have no idea how to chart a place properly. Perhaps someone could teach you." instead.

Check charting when the location is charted:
	say "You have already charted this place." instead.

Carry out charting:
	now the location is charted;
	increase rooms-charted by 1;
	say "You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)";
	if the location is the Wreck and the reed pipe is off-stage:
		move the reed pipe to the Wreck;
		say "[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth."

Deciphering is an action applying to nothing.
Understand "read signs" or "read glyphs" or "read carvings" or "decipher" or "decipher signs" as deciphering.

Check deciphering when glyph-level is 0:
	say "The carvings are only scratches to you. Perhaps someone could teach you to read them." instead.

Check deciphering when the location is bare:
	say "You see nothing carved here." instead.

Check deciphering when the location is deciphered:
	say "You have already read everything carved here." instead.

Check deciphering when the location is the Lighthouse and glyph-level is less than 2:
	say "The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill." instead.

Carry out deciphering:
	now the location is deciphered;
	increase glyphs-read by 1;
	if the location is the Cave:
		say "The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)";
	otherwise if the location is the Shrine:
		say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)";
	otherwise if the location is the Wreck:
		say "Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)";
	otherwise if the location is the Lighthouse:
		say "Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)";
		if the silver flute is off-stage:
			move the silver flute to the Lighthouse;
	otherwise if the location is the Ruins:
		say "The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)"

Playing is an action applying to one thing.
Understand "play [something]" as playing.

Check playing when the noun is not an instrument:
	say "You cannot play that." instead.

Check playing when the player does not carry the noun:
	say "You need to be holding it first." instead.

Check playing when the difficulty of the noun is greater than music-level:
	say "You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet." instead.

Carry out playing:
	if the player is in the Grove:
		now tune-menu-open is true;
		now the tune instrument is the noun.

Report playing:
	if the player is in the Grove:
		say "You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.";
	otherwise:
		say "You play a few notes on [the noun]. The wind carries them away over the island."

Carry out picking when tune-menu-open is true:
	if the number understood is the correct tune of the tune instrument:
		say "The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.";
	otherwise:
		say "The songbird tilts its head and stays silent. Perhaps that was not the right tune."

Before going when tune-menu-open is true:
	now tune-menu-open is false.

Speaking is an action applying to one topic.
Understand "say [text]" as speaking.
Understand "speak [text]" as speaking.

Check speaking when the player is not in the Ruins:
	say "Your voice echoes and fades." instead.

Check speaking when ruins-door-revealed is false:
	say "Your voice echoes and fades." instead.

Check speaking when vault-open is true:
	say "The stone door already stands open." instead.

Check speaking when the player's command does not include "sael ruun varen":
	say "Your words fade, unanswered." instead.

Check speaking when ancient-phrase-known is false:
	say "The words feel empty in your mouth, as if you were repeating a sound without understanding it." instead.

Carry out speaking:
	now vault-open is true.

Report speaking:
	say "As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond."

Section 15 - Expansion new places and things

The Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.

The Grove is west of the Shrine. "Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch."
The Ruins are east of the Shrine. "Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine."
The Vault is east of the Ruins. "A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient."

Before going east when the player is in the Ruins and vault-open is false:
	say "Only solid wall lies that way." instead.

The songbird is in the Grove. It is scenery.
The description of the songbird is "A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune."

The stone door is a thing. It is scenery.
The description of the stone door is "A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you."

Instead of opening the stone door when vault-open is false:
	say "The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you."

Instead of pushing the stone door when vault-open is false:
	say "You throw your weight against the stone door. It does not move at all."

Instead of pulling the stone door when vault-open is false:
	say "There is nothing to grip. The stone door does not move."

The clay ocarina is an instrument in the Shrine. "A clay ocarina rests on a flat stone."
The description of the clay ocarina is "A palm-sized clay ocarina with four finger holes, glazed the color of the sea."
The difficulty of the clay ocarina is 1.
The correct tune of the clay ocarina is 2.

The reed pipe is an instrument.
The initial appearance of the reed pipe is "A reed pipe lies wrapped in oilcloth beneath the keel."
The description of the reed pipe is "A shepherd's reed pipe of seven hollow tubes, bound with waxed thread."
The difficulty of the reed pipe is 2.
The correct tune of the reed pipe is 3.

The silver flute is an instrument.
The initial appearance of the silver flute is "A silver flute lies wrapped in cloth behind a loose stone."
The description of the silver flute is "A slender silver flute, tarnished but sound. Delicate glyphs run along its length."
The difficulty of the silver flute is 3.
The correct tune of the silver flute is 1.

The brass dividers are in the Lighthouse.
The initial appearance of the brass dividers is "A pair of brass dividers lies in the dust beneath the window."
The description of the brass dividers is "A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg."

The worn songbook is in the Ruins. "A worn songbook lies half-buried in the rubble, its pages stiff with damp."
The description of the worn songbook is "A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line."

The glass bottle is a closed openable container. It is carried by Kael.
The description of the glass bottle is "A small bottle of thick green glass, stoppered with wax."
The manuscript is in the glass bottle.
The description of the manuscript is "A brittle sheet covered in dense, flowing script. It is clearly very old."

Carry out taking the manuscript:
	now manuscript-found is true.

Instead of asking Kael for the glass bottle when Kael carries the glass bottle:
	if the attitude of Kael is not friendly:
		say "Kael will not even look at you.";
	otherwise if the affection of Kael is less than 7:
		say "Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'";
	otherwise:
		move the glass bottle to the player;
		say "Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands."

Instead of showing the manuscript to Mira when the player carries the manuscript:
	if the attitude of Mira is not friendly:
		say "Mira will not even look at it.";
	otherwise if manuscript-shown is true:
		say "Mira has already studied the manuscript.";
	otherwise:
		now manuscript-shown is true;
		say "Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'"

Report examining the manuscript when ancient-level is 0:
	say "You cannot read a word of it. Perhaps Mira would recognize the script."

Report examining the manuscript when ancient-level is at least 1:
	if manuscript-translated is false:
		now manuscript-translated is true;
		increase translations-done by 1;
	now ancient-phrase-known is true;
	say "The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory."

Report examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:
	now tablet-translated is true;
	increase translations-done by 1;
	say "With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'"

Report examining the logbook when ancient-level is at least 1 and logbook-translated is false:
	now logbook-translated is true;
	increase translations-done by 1;
	say "Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten."

To translate the cave wall:
	if ancient-level is at least 1 and wall-translated is false:
		now wall-translated is true;
		increase translations-done by 1;
		say "[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'"

Instead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:
	move the brass dividers to Mira;
	now dividers-returned is true;
	raise affection of Mira by 3;
	say "Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'Where did you find these?' She laughs, and her eyes shine. 'Thank you.'";
	recall the dividers memory;
	update familiarity of Mira.

Instead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:
	move the worn songbook to Kael;
	now songbook-returned is true;
	raise affection of Kael by 3;
	say "Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'";
	recall the songbook memory;
	update familiarity of Kael.

Part C - Debug and tests (remove before release)

Checking mood is an action out of world.
Understand "mood" as checking mood.

Carry out checking mood:
	say "Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]";
	say "Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]";
	say "Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if]."

Test mira-route with "north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes".
Test kael-route with "south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes".
Test triangle with "south / take shard / south / take compass / north / north / north / north / take amulet / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes".
Test alone with "talk to kael / 3 / 3 / 1 / east / down / sail away / yes".
Test lore-alone with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes".
Test logbook-route with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes".
Test hidden-cove with "east / down / sail away / mood".
Test no-return with "north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west".
Test gated with "north / talk to mira / 2 / 1 / talk to mira / mood".
Test too-soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / 3 / mood".
Test nickname with "north / talk to mira / 2 / 1 / mood".
Test ruins-route with "south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / north / north / take amulet / take ocarina / south / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / take dividers / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / east / east / take songbook / examine door / say sael ruun varen / east / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes".
Test lesson-locked with "north / talk to mira / 2 / 1 / learn cartography / skills".
Test hidden-things with "learn cartography / draw map / play ocarina / say sael ruun varen".

Checking memories is an action out of world.
Understand "memories" as checking memories.

Carry out checking memories:
	say "Amulet memory: [if amulet-memory-unlocked is true]unlocked[otherwise]locked[end if]. Sea-glass memory: [if sea-glass-memory-unlocked is true]unlocked[otherwise]locked[end if]. Dividers memory: [if dividers-memory-unlocked is true]unlocked[otherwise]locked[end if]. Songbook memory: [if songbook-memory-unlocked is true]unlocked[otherwise]locked[end if]."

Test memory-amulet with "north / north / take amulet / south / give amulet to mira / memories / mood".
Test memory-shard with "south / take shard / north / give shard to kael / memories / mood".
Test memory-dividers with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take dividers / south / west / north / give dividers to mira / memories / mood".
Test memory-songbook with "north / north / east / take songbook / west / south / south / give songbook to kael / memories / mood".
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T09:44:16Z

- Message ID: `3dc4e2e3-5d86-4f4a-8672-bebfb9b5a2b7`
- Node ID: `3dc4e2e3-5d86-4f4a-8672-bebfb9b5a2b7`
- Parent: `0ed96cc3-ef86-4cf7-af13-71d02241df6d`
- Children: `a8973477-8b64-40be-a321-b83b55127449`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"a14115ff-1417-47d2-b83f-7ede660baaad"}
```

## assistant — 2026-12-15T09:44:16Z

- Message ID: `a8973477-8b64-40be-a321-b83b55127449`
- Node ID: `a8973477-8b64-40be-a321-b83b55127449`
- Parent: `3dc4e2e3-5d86-4f4a-8672-bebfb9b5a2b7`
- Children: `dd7a5a2e-2d50-4300-a04c-c044897e3b03`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Mam już pełny kod aktualnej wersji **The Lost Island** — od Part A do testów. Będę traktować ten fragment jako nową wersję bazową, a nie zakładać, że wcześniejsze propozycje zmian zostały już wdrożone.

Widzę, że część wcześniejszych ustaleń jest już uwzględniona:
- Silver Amulet znajduje się w Shrine.
- Brass Dividers znajdują się w Lighthouse.
- Worn Songbook znajduje się w Ruins.
- Cztery wspomnienia odblokowują się jednorazowo po podarowaniu przedmiotów.
- Nagroda Songbird została usunięta, ale zagadka muzyczna pozostała.

**Ważna obserwacja:** w przesłanym kodzie nie ma jeszcze implementacji drugiego przejścia, zachowywania stanu pomiędzy przejściami ani finału z grobem i fotografią. Obecne zakończenia nadal obsługują wyłącznie samotne odejście lub odejście z jednym z bohaterów.

Czy mam teraz przeprowadzić **pełny audyt kodu** — poprawność składni i mechaniki Inform 7, wykrywanie błędów logicznych, zgodność z ustaleniami fabularnymi oraz przygotowanie konkretnych poprawek?
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"3dc4e2e3-5d86-4f4a-8672-bebfb9b5a2b7"}
```

## user — 2026-12-15T09:44:27Z

- Message ID: `dd7a5a2e-2d50-4300-a04c-c044897e3b03`
- Node ID: `dd7a5a2e-2d50-4300-a04c-c044897e3b03`
- Parent: `a8973477-8b64-40be-a321-b83b55127449`
- Children: `9df57ff2-ba55-47fd-aafc-144a6918e7d7`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
tak
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T09:44:31Z

- Message ID: `9df57ff2-ba55-47fd-aafc-144a6918e7d7`
- Node ID: `9df57ff2-ba55-47fd-aafc-144a6918e7d7`
- Parent: `dd7a5a2e-2d50-4300-a04c-c044897e3b03`
- Children: `5d78ab4c-99a6-4ec9-863f-140e8886b84f`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Auditing the code","content":"I’m reviewing the Inform 7 logic for syntax, rule-order, and state-management problems. I’m checking conversation actions, menu handling, defaults, and whether values are safely constrained before they’re used.","chunks":[],"finished":true},{"summary":"Continuing the audit","content":"I’m checking rule ordering next. The action handlers appear to run in a workable sequence, but I’m watching for compile-time syntax issues, overlapping report rules, persistent state, and actions that lack the intended access checks.","chunks":[],"finished":true},{"summary":"Reviewing interactions","content":"I’m continuing through object placement, travel routes, dialogue progression, and gift reactions. The main risks now are inaccessible locations, state flags that persist unexpectedly, and special-case rules overriding general behavior.","chunks":[],"finished":true},{"summary":"Checking compilation risks","content":"I’m identifying remaining concerns: unused flags, dialogue access, container handling, lesson prerequisites, room-property defaults, and whether test routes actually reach every required location in the intended order.","chunks":[],"finished":true},{"summary":"Tracing state transitions","content":"I’m narrowing the biggest logic risk to progression: final dialogue access depends on romance state, so confessing too early may permanently prevent that character’s concluding stage and its associated fulfillment path.","chunks":[],"finished":true},{"summary":"Audited code interactions, compilation risks, and state transitions","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"4519df8b-4044-4338-bc28-37ad5f9980c8"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Auditing the code","content":"I’m reviewing the Inform 7 logic for syntax, rule-order, and state-management problems. I’m checking conversation actions, menu handling, defaults, and whether values are safely constrained before they’re used.","chunks":[],"finished":true},{"summary":"Continuing the audit","content":"I’m checking rule ordering next. The action handlers appear to run in a workable sequence, but I’m watching for compile-time syntax issues, overlapping report rules, persistent state, and actions that lack the intended access checks.","chunks":[],"finished":true},{"summary":"Reviewing interactions","content":"I’m continuing through object placement, travel routes, dialogue progression, and gift reactions. The main risks now are inaccessible locations, state flags that persist unexpectedly, and special-case rules overriding general behavior.","chunks":[],"finished":true},{"summary":"Checking compilation risks","content":"I’m identifying remaining concerns: unused flags, dialogue access, container handling, lesson prerequisites, room-property defaults, and whether test routes actually reach every required location in the intended order.","chunks":[],"finished":true},{"summary":"Tracing state transitions","content":"I’m narrowing the biggest logic risk to progression: final dialogue access depends on romance state, so confessing too early may permanently prevent that character’s concluding stage and its associated fulfillment path.","chunks":[],"finished":true},{"summary":"Audited code interactions, compilation risks, and state transitions","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"4519df8b-4044-4338-bc28-37ad5f9980c8"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"4519df8b-4044-4338-bc28-37ad5f9980c8"}
```

## assistant — 2026-12-15T09:45:43Z

- Message ID: `5d78ab4c-99a6-4ec9-863f-140e8886b84f`
- Node ID: `5d78ab4c-99a6-4ec9-863f-140e8886b84f`
- Parent: `9df57ff2-ba55-47fd-aafc-144a6918e7d7`
- Children: `b23096eb-03cf-4bab-b87b-53e659b63823`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"28382c21-9cea-4c6b-8c9e-b41cb3e2593d"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"28382c21-9cea-4c6b-8c9e-b41cb3e2593d"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"3ae17b03-4f5f-4b19-bb65-6fd799cf4014"}
```

## assistant — 2026-12-15T09:45:43Z

- Message ID: `b23096eb-03cf-4bab-b87b-53e659b63823`
- Node ID: `b23096eb-03cf-4bab-b87b-53e659b63823`
- Parent: `5d78ab4c-99a6-4ec9-863f-140e8886b84f`
- Children: `8a05c7b3-0e23-4df8-bbaf-e36d7b85ca04`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 1m 5s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 1m 5s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"aa776707-4f62-4fa1-94d4-f140d8a74506"}
```

## assistant — 2026-12-15T09:44:53Z

- Message ID: `8a05c7b3-0e23-4df8-bbaf-e36d7b85ca04`
- Node ID: `8a05c7b3-0e23-4df8-bbaf-e36d7b85ca04`
- Parent: `b23096eb-03cf-4bab-b87b-53e659b63823`
- Children: `b2af9546-b943-4100-a173-ffa474c48700`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
# The Lost Island – audyt kodu

Przeanalizowałem przesłany kod pod kątem składni Inform 7, działania mechanik, spójności fabularnej i zgodności z ustalonym kierunkiem rozwoju gry.

**Wstępny werdykt:** obecna wersja ma już solidny szkielet pierwszego przejścia. System relacji, sześć poziomów dialogów, nauka umiejętności, eksploracja i cztery wspomnienia są ze sobą w dużej mierze powiązane. Nie jest to jednak jeszcze wersja gotowa do rozbudowy o drugie przejście i finał fabularny. Są problemy, które warto rozwiązać wcześniej, żeby nie budować nowych mechanik na niepewnych podstawach.

Rozdzielam poniżej:
1. błędy i ryzyka w obecnym kodzie;
2. problemy z logiką rozgrywki;
3. kwestie fabularne;
4. plan poprawek w kolejności ich wdrażania.

Nie będę na tym etapie przepisywał całego programu. Najpierw ustalmy poprawną bazę.

---

## 1. Problemy krytyczne

### 1.1. Brak implementacji drugiego przejścia

<badge color="danger">Brakująca mechanika</badge>

W kodzie nie ma jeszcze:
- flagi ukończenia pierwszego przejścia;
- rozpoznawania, czy gracz rozpoczął drugie przejście;
- mechanizmu ponownego rozpoczęcia historii;
- zachowania ekwipunku i umiejętności;
- zachowania przedmiotów przekazanych NPC;
- resetowania zażyłości i postępu relacji;
- nowych dialogów dotyczących zachowanych wspomnień gracza;
- osobnego warunku odblokowania ostatecznego zakończenia.

Obecna akcja `departing` kończy historię przez `conclude the story`. Nie ma możliwości przejścia z tego zakończenia do nowej rozgrywki.

To nie jest błąd obecnego pierwszego przejścia, ale najważniejszy brak względem docelowej wersji gry.

### 1.2. Warunki ostatnich poziomów dialogów

<badge color="warning">Wymaga decyzji i testu</badge>

W Section 3 znajduje się:

```inform7
if N is 6 and Mira is unromanced:
    decide no;
```

oraz analogiczny warunek dla Kaela.

Oznacza to, że szósty poziom dialogu jest dostępny tylko wtedy, gdy dana postać nie została jeszcze wybrana jako partner romantyczny.

Ma to istotną konsekwencję: jeżeli gracz wyzna miłość zbyt wcześnie, zablokuje sobie ostatni poziom dialogu tej postaci, a więc również możliwość ustawienia jej jako `fulfilled`.

W obecnym systemie może to być zamierzona mechanika, ale musi być świadomym wyborem projektowym.

**Moja rekomendacja:** zachować ten warunek, jeżeli gracz ma najpierw poznać pełną historię postaci, a dopiero później wybrać romans. Trzeba jednak jasno sprawdzić, czy kolejność rozmów i wyznania nie tworzy niezamierzonej blokady.

### 1.3. Testy nie potwierdzają jeszcze poprawności wszystkich ścieżek

Obecne testy są przydatne, ale nie pokrywają wszystkich kombinacji:
- rozpoczęcie rozmowy z postacią podczas niedokończonego dialogu z drugą;
- próba odejścia podczas rozmowy;
- wyznanie podczas aktywnego szóstego poziomu;
- próba wyznania przy zażyłości 7;
- równoczesne osiągnięcie 10 punktów zażyłości;
- odblokowanie wspomnień i ponowne przekazanie tych samych przedmiotów;
- zachowanie przedmiotów po przejściu do drugiej rozgrywki.

Warto dodać testy tych przypadków, zanim zaczniemy dodawać kolejne systemy.

---

## 2. Mechanika relacji

### 2.1. Rywalizacja

Obecna logika jest spójna z ustaleniami:

- przekroczenie progu 6 powoduje utratę 1 punktu przez rywala;
- przekroczenie progu 8 powoduje kolejną utratę 1 punktu;
- utrata punktów nie zachodzi, jeżeli rywal jest już w romansie;
- osiągnięcie 10 przez obie postacie przed wyznaniem prowadzi do załamania trójkąta;
- wyznanie powoduje wrogość rywala przy zażyłości co najmniej 6, a w przeciwnym razie obojętność.

**Tego systemu nie należy zmieniać przy implementacji drugiego przejścia.** Ma działać identycznie jak w pierwszym.

### 2.2. Ostrzeżenie o trójkącie

W `settle the love triangle` ostrzeżenie pojawia się, gdy:
- obie postacie są familiar;
- najwyższa zażyłość wynosi co najmniej 8;
- ostrzeżenie nie zostało jeszcze przekazane.

To rozsądny warunek. Jedna rzecz do sprawdzenia: czy `Final-warning-given` nie powinno być resetowane przy rozpoczęciu drugiego przejścia. Ponieważ relacje zaczynają się od nowa, ostrzeżenie dotyczące nowego trójkąta również powinno móc pojawić się ponownie.

### 2.3. Spadek zażyłości rywala

`drain level` jest właściwie użyty do zapobiegania wielokrotnemu naliczaniu tej samej kary.

Przy drugim przejściu należy jednak pamiętać o zresetowaniu `drain level` obu postaci. W przeciwnym razie progi 6 i 8 nie zadziałają ponownie.

---

## 3. Eksploracja i umiejętności

### 3.1. Cartography

System działa następująco:
- poziom 1 – możliwość rysowania map;
- poziom 2 – po zmapowaniu 4 miejsc;
- poziom 3 – po zmapowaniu 8 miejsc.

Nie widzę tu oczywistego błędu logicznego.

Warto natomiast pamiętać, że licznik obejmuje wszystkie odwiedzone pomieszczenia, w których gracz wykona `DRAW MAP`, a nie tylko konkretne miejsca istotne fabularnie. To daje swobodę eksploracji, ale pozwala również zdobywać poziomy w mniej naturalny sposób.

### 3.2. Glyph Reading

Poziomy wymagają przeczytania odpowiednio 2 i 4 miejsc. W kodzie dostępnych jest pięć pomieszczeń z inskrypcjami:
- Cave;
- Shrine;
- Wreck;
- Lighthouse;
- Ruins.

To działa logicznie. Lighthouse wymaga poziomu 2, co jest dobrym przykładem stopniowego odblokowywania eksploracji.

### 3.3. Ancient Language

System wymaga:
- odnalezienia Manuscript;
- pokazania go Mirze;
- rozpoczęcia nauki;
- przetłumaczenia kolejnych tekstów.

Są jednak dwa szczegóły do poprawienia lub świadomego zaakceptowania:

1. `manuscript-found` jest ustawiane, ale w pokazanym kodzie nie jest wykorzystywane w żadnym warunku. To obecnie zbędna flaga.
2. `translations-done` zwiększa się po tłumaczeniu czterech źródeł, ale nie ma zabezpieczenia przed ewentualnym ponownym naliczeniem poza osobnymi flagami `*-translated`. To zabezpieczenie jest poprawne, lecz trzeba zachować je również przy implementacji resetu drugiego przejścia.

### 3.4. Muzyka i Songbird

Usunięcie nagrody Songbird jest zgodne z nowym projektem. Zagadkę muzyczną można nadal rozwiązać, ale nie prowadzi ona już do zdobycia Brass Dividers.

Nie ma potrzeby usuwać:
- trzech instrumentów;
- trzech poziomów Music;
- trzech poprawnych melodii;
- reakcji Songbird na prawidłowe i nieprawidłowe wykonanie.

Flaga `Dividers-delivered` wygląda obecnie na nieużywaną. Można ją usunąć po sprawdzeniu wszystkich odwołań w całym projekcie.

---

## 4. Przedmioty i wspomnienia

### 4.1. Aktualne rozmieszczenie przedmiotów

<badge color="success">Zgodne z ustaleniami</badge>

| Przedmiot | Lokalizacja | Docelowy odbiorca | Nagroda |
|---|---|---|---:|
| Silver Amulet | Shrine | Mira | +2 |
| Green Sea Glass | Tidepools | Kael | +2 |
| Brass Dividers | Lighthouse | Mira | +3 |
| Worn Songbook | Ruins | Kael | +3 |

Rozmieszczenie odpowiada ustalonemu projektowi.

### 4.2. Wspomnienia

Cztery funkcje `recall ... memory` są poprawnie zabezpieczone flagami. Każda scena może zostać wyświetlona tylko raz.

Ważne jest również to, że wspomnienia nie są uzależnione od wysokiej zażyłości. To właściwe rozwiązanie: przedmioty mają odblokowywać fragmenty przeszłości, a nie być kolejną nagrodą za rozwijanie romansu.

Nie zmieniałbym obecnie treści tych scen. Są wystarczająco niepełne, aby nie zdradzać tożsamości wspólnego ojca.

### 4.3. Ryzyko fabularne: inskrypcja w Shrine

<badge color="danger">Ważne do poprawienia</badge>

W `Deciphering` znajduje się:

```inform7
otherwise if the location is the Shrine:
    say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)";
```

To może przedwcześnie ujawnić istnienie grobu i osłabić znaczenie finałowego odkrycia.

Zgodnie z ustaleniami grób ma być elementem ostatniej lokacji drugiego przejścia. Nie powinien być sugerowany w taki sposób już podczas pierwszej eksploracji Shrine.

**Rekomendacja:** zmienić tekst na neutralny opis dawnych znaków i ich przeznaczenia. Nie wspominać o grobie, pochówku ani ostatnim życzeniu konkretnej osoby.

Dodatkowo obecny tekst o „keeper's grave” może wprowadzić gracza w błąd: może uznać, że grób z finału został już odnaleziony.

### 4.4. Brass Dividers i Songbook

Obie specjalne reakcje są poprawnie oddzielone od ogólnego systemu prezentów. Zachowują nagrody +3, przenoszą przedmiot do NPC i aktualizują znajomość.

W szczególności zachowałbym:

```inform7
'He wrote the ending after all,' he says
```

Ta kwestia nie zdradza jeszcze, kim był autor piosenki, więc nie narusza tajemnicy.

---

## 5. Zakończenia i fabuła

### 5.1. Obecne zakończenia

Aktualnie `conclude the story` obsługuje:
- samotne odejście po załamaniu trójkąta;
- odejście z Mirą;
- odejście z Kaelem;
- samotne odejście bez przeczytania ostrzeżenia;
- samotne odejście z wiedzą o klątwie.

Warianty `fulfilled` zapewniają dodatkowe zakończenia, jeżeli postać odzyskała część swojej przeszłości.

To jest poprawna struktura dla pierwszego przejścia.

### 5.2. Samotne odejście jako warunek drugiego przejścia

W obecnym kodzie samotne odejście nie zapisuje jeszcze osobnego stanu ukończenia pierwszego przejścia.

Potrzebna będzie flaga, która jednoznacznie odróżni:
- pierwsze ukończenie gry samotnym odejściem;
- zwykłe zakończenie romantyczne;
- samotne odejście po załamaniu trójkąta;
- rozpoczęcie drugiego przejścia.

Nie należy opierać tego wyłącznie na aktualnym stanie `romanced` lub `triangle-collapse`. Potrzebny jest trwały zapis, że gracz rzeczywiście ukończył pierwsze przejście w wymagany sposób.

### 5.3. Ostateczne zakończenie

Docelowy finał nie może być kolejnym wariantem obecnego `conclude the story`.

Powinien mieć własne warunki, obejmujące:
- ukończone pierwsze przejście samotnym odejściem;
- rozpoczęte drugie przejście;
- właściwy stan relacji z Mirą i Kaelem;
- dotarcie do ostatniej lokacji;
- odnalezienie i zbadanie grobu;
- przeczytanie inskrypcji z imieniem ojca;
- zebranie wszystkich fragmentów fotografii;
- złożenie pełnej fotografii;
- ujawnienie prawdy o wspólnym ojcu.

Warunek relacji musi dopuszczać:
- przyjaźń z obojgiem;
- romans z jedną postacią i przyjaźń z drugą.

Nie może dopuszczać romansu z obojgiem.

### 5.4. Ochrona twistu

Obecne dialogi Kaela o ojcu powinny pozostać bez zmian. Dotyczy to szczególnie jego opowieści o rybaku, kompasie i piosence.

W przyszłości trzeba również uważać na dialogi Miry o latarniku. Wspólna tożsamość obu ojców powinna zostać ujawniona dopiero po złożeniu fotografii i odkryciu grobu.

Obecne wspomnienia prezentowe nie ujawniają tej prawdy. Nie dodawałbym do nich żadnych nowych szczegółów łączących wspomnienia Kaela i Miry.

---

## 6. Pozostałe problemy techniczne i porządkowe

| Element | Ocena | Uwagi |
|---|---|---|
| `manuscript-found` | Do usunięcia lub wykorzystania | Flaga jest ustawiana, ale nie wpływa na mechanikę. |
| `Dividers-delivered` | Do usunięcia lub wykorzystania | Po usunięciu nagrody Songbird prawdopodobnie nie jest już potrzebna. |
| `last stage` | Działa | Wartości 6 są ustawiane na początku gry. |
| `progress` | Działa | Przechowuje ukończony poziom dialogu. |
| `talk stage` | Wymaga testów | Kontroluje aktywną rozmowę i blokuje ruch. |
| `tune-menu-open` | Działa koncepcyjnie | Warto przetestować przechodzenie między menu muzycznym i dialogowym. |
| `fulfilled` | Działa | Umożliwia specjalne zakończenia, ale wymaga ukończenia tier 6. |
| `familiar` | Działa | Odblokowuje wyższe poziomy dialogów. |
| `warned` | Działa | Zapobiega wielokrotnemu wyświetlaniu ostrzeżenia o spadku zażyłości. |

Nie mogę zagwarantować kompilacji bez uruchomienia projektu w kompilatorze Inform 7. Powyższe uwagi są audytem statycznym, a nie wynikiem wykonania wszystkich testów.

---

## 7. Audyt testów

Obecne testy pokrywają sporo podstawowych mechanik. Nie wszystkie jednak sprawdzają to, co sugerują ich nazwy.

### Testy, które warto zachować

- `mira-route`
- `kael-route`
- `triangle`
- `alone`
- `lore-alone`
- `logbook-route`
- `hidden-cove`
- `no-return`
- `gated`
- `too-soon`
- `bad-choices`
- `nickname`
- `ruins-route`
- `lesson-locked`
- `hidden-things`
- cztery testy wspomnień

### Testy wymagające korekty

**`mira-route` i `kael-route`**

Warto sprawdzić przebieg rozmowy po wyznaniu. W obecnej mechanice wyznanie nie kończy automatycznie aktywnego dialogu. Jeżeli gracz jest w środku tier 5, rozmowa nadal oczekuje na odpowiedź. Następne `talk to Mira` lub `talk to Kael` zostanie zablokowane.

To może być zamierzone, ale testy powinny uwzględniać tę sytuację i nie sugerować, że rozmowa została zakończona.

**`ruins-route`**

To najważniejszy test integracyjny. Sprawdza jednocześnie:
- zdobywanie instrumentów;
- naukę czterech umiejętności;
- odblokowanie Ruins;
- otwarcie Vault;
- odnalezienie obu specjalnych prezentów;
- przekazanie prezentów NPC.

Powinien pozostać testem referencyjnym, ale po zmianach trzeba sprawdzić, czy jego kolejność czynności nadal odpowiada aktualnym wymaganiom.

**Testy pamięci**

Są dobrze rozdzielone. Dodałbym jednak test sprawdzający, czy ponowne przekazanie przedmiotu nie wyświetla wspomnienia drugi raz. Obecnie przedmioty są przenoszone do NPC, więc zwykłe ponowne podarowanie nie powinno być możliwe. Mimo to warto przetestować same flagi i ich zachowanie w drugim przejściu.

---

## 8. Kolejność wdrażania poprawek

Nie polecam od razu implementować całego drugiego przejścia. Najpierw uporządkujmy pierwsze.

<box border radius="lg" gap={3} padding={3}>
  **Etap 1 – stabilizacja obecnej wersji**

  <badge color="danger">Priorytet najwyższy</badge>
  - Poprawić opis inskrypcji w Shrine, usuwając przedwczesną wzmiankę o grobie.
  - Zweryfikować zachowanie dialogów po wyznaniu.
  - Uruchomić testy wszystkich podstawowych ścieżek.
  - Sprawdzić, czy nie ma błędów kompilacji.
  <divider color="subtle"/>
  **Etap 2 – uporządkowanie zmiennych i stanów**
  - Zweryfikować wykorzystanie `manuscript-found` i `Dividers-delivered`.
  - Określić dokładnie, które zmienne będą resetowane, a które zachowywane.
  - Oddzielić stan pierwszego przejścia od stanu drugiego.
  <divider color="subtle"/>
  **Etap 3 – drugie przejście**
  - Dodać warunek odblokowania.
  - Dodać rozpoczęcie nowej rozgrywki.
  - Zachować przedmioty i umiejętności gracza.
  - Zachować przedmioty otrzymane przez NPC i odblokowane wspomnienia.
  - Zresetować relacje, zażyłość i odpowiedni postęp rozmów.
  - Dodać nowe dialogi.
  <divider color="subtle"/>
  **Etap 4 – ostatnia lokacja i finał**
  - Dodać grób i inskrypcję.
  - Dodać fragmenty fotografii.
  - Dodać możliwość złożenia pełnej fotografii.
  - Ujawnić wspólnego ojca Miry i Kaela.
  - Dodać warunki wspólnego opuszczenia wyspy.
  <divider color="subtle"/>
  **Etap 5 – testy regresji**
  - Ponownie sprawdzić wszystkie zakończenia pierwszego przejścia.
  - Sprawdzić wszystkie warianty drugiego przejścia.
  - Sprawdzić zachowywanie przedmiotów, umiejętności i wspomnień.
  - Sprawdzić, czy twist nie jest zdradzany wcześniej.
</box>

## 9. Najważniejsze decyzje projektowe przed implementacją

Mam trzy kwestie, które warto rozstrzygnąć przed modyfikacją kodu:

1. **Tier 6 i romans:** proponuję zachować obecną zasadę, że gracz powinien ukończyć ostatni poziom dialogu przed wyznaniem. Pozwala to uniknąć utraty ważnych treści.
2. **Shrine:** proponuję całkowicie usunąć z inskrypcji informację o grobie. Shrine powinno pozostać miejscem związanym z dawnymi znakami, nie finałowym pochówkiem.
3. **Reset drugiego przejścia:** proponuję stworzyć osobną procedurę resetującą wyłącznie wskazane zmienne. Nie resetować całego świata automatycznie, bo groziłoby to utratą przedmiotów i postępu, który ma zostać zachowany.

**Moja rekomendacja:** zacznijmy od Etapu 1. Najpierw doprowadźmy obecną wersję pierwszego przejścia do stabilnego stanu, a dopiero potem dodawajmy mechanikę drugiego przejścia. W ten sposób łatwiej będzie odróżnić istniejące błędy od tych wprowadzonych przez nowe funkcje.

Następny krok: mogę przygotować dokładne poprawki do Etapu 1, wskazując, które fragmenty zastąpić, a które dodać, bez przepisywania całego kodu.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"view_state":{},"code_blocks":{"0":{"id":"n285jg","edited":false,"previewable":false,"preview_language":null},"1":{"id":"ij6rg6","edited":false,"previewable":false,"preview_language":null},"2":{"id":"o2hn6f","edited":false,"previewable":false,"preview_language":null}},"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null}],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"b23096eb-03cf-4bab-b87b-53e659b63823"}
```

## user — 2026-12-15T09:45:57Z

- Message ID: `b2af9546-b943-4100-a173-ffa474c48700`
- Node ID: `b2af9546-b943-4100-a173-ffa474c48700`
- Parent: `8a05c7b3-0e23-4df8-bbaf-e36d7b85ca04`
- Children: `596a2e2a-3f56-4fd2-ae73-4ca8d5bf05f2`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
| &#x20; |
| ------ |

You wrote '"Broken walls and fallen pillars li [...] ath leads back west to the  shrine."'  image (image): but a second '[if ...]' text  substitution occurs inside an existing one, which makes this text too  complicated. While a single text can contain more than one '[if ...]', this can  only happen if the old if is finished with an '[end if]' or the new one is  written '[otherwise if]'. If you need more complicated variety than this allows,  the best approach is to define a new text substitution of your own ('To say  fiddly details: ...') and then use it in this text by including the '[fiddly  details]'.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"serialization_metadata":{"render_format":"markdown"}}
```

## assistant — 2026-12-15T09:46:00Z

- Message ID: `596a2e2a-3f56-4fd2-ae73-4ca8d5bf05f2`
- Node ID: `596a2e2a-3f56-4fd2-ae73-4ca8d5bf05f2`
- Parent: `b2af9546-b943-4100-a173-ffa474c48700`
- Children: `fdb01d64-3bd3-4106-95d7-ffe81bd1ff08`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for a couple of seconds"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"203a3984-d4f8-4ed5-a55b-cf67f7ef0adf"}
```

## assistant — 2026-12-15T09:46:00Z

- Message ID: `fdb01d64-3bd3-4106-95d7-ffe81bd1ff08`
- Node ID: `fdb01d64-3bd3-4106-95d7-ffe81bd1ff08`
- Parent: `596a2e2a-3f56-4fd2-ae73-4ca8d5bf05f2`
- Children: `dfcdfaef-3d11-4f3e-b7bf-31052bc31334`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
To błąd składni Inform 7 dotyczący **zagnieżdżonych podstawień warunkowych** (`[if ...]`).

W jednym podstawieniu tekstowym Inform 7 nie pozwala rozpocząć kolejnego `[if ...]`, zanim poprzedni nie zostanie zakończony przez `[end if]`. Można natomiast używać `[otherwise if ...]`.

### Jak to naprawić

Jeżeli masz konstrukcję podobną do tej:

```inform7
say "Broken walls and fallen pillars lie here.
[if condition A]
    ...
    [if condition B]
        ...
    [end if]
[otherwise]
    ...
[end if]";
```

przenieś wewnętrzny warunek do osobnej frazy:

```inform7
To say fiddly details:
    if condition B:
        say "...";
    otherwise:
        say "...".
```

A następnie użyj jej w opisie:

```inform7
say "Broken walls and fallen pillars lie here.
[if condition A]
    [fiddly details]
[otherwise]
    ...
[end if]";
```

### Potrzebuję jednego fragmentu

Wklej mi **całą definicję opisu lokacji Ruins**, w której występuje tekst zaczynający się od `Broken walls and fallen pillars...`.

Przygotuję poprawioną wersję dokładnie pod Twój kod, zachowując istniejące warunki, teksty i wyświetlanie obrazów. Nie będę zmieniał mechaniki lokacji.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6","code_blocks":{"0":{"id":"0spl6t","edited":false,"previewable":false,"preview_language":null},"1":{"id":"4wo9yu","edited":false,"previewable":false,"preview_language":null},"2":{"id":"fhxakx","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6","parent_id":"596a2e2a-3f56-4fd2-ae73-4ca8d5bf05f2"}
```

## user — 2026-12-15T09:46:32Z

- Message ID: `dfcdfaef-3d11-4f3e-b7bf-31052bc31334`
- Node ID: `dfcdfaef-3d11-4f3e-b7bf-31052bc31334`
- Parent: `fdb01d64-3bd3-4106-95d7-ffe81bd1ff08`
- Children: `61a56a2b-6835-4099-90f8-053a91386103`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
The Ruins are east of the Shrine. "Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine."
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T09:46:32Z

- Message ID: `61a56a2b-6835-4099-90f8-053a91386103`
- Node ID: `61a56a2b-6835-4099-90f8-053a91386103`
- Parent: `dfcdfaef-3d11-4f3e-b7bf-31052bc31334`
- Children: `0fdc01ae-243f-426b-aec0-d2bf42488c0d`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
Problem znajduje się w tym fragmencie:

```inform7
[if ruins-door-revealed is true]
...
[if vault-open is true]
```

Drugi `[if]` rozpoczyna się przed zakończeniem pierwszego. Wystarczy zastąpić go przez osobną frazę tekstową.

### 1. Dodaj tę frazę przed definicją Ruins

```inform7
To say vault door description:
    if vault-open is true:
        say ", open to the dark";
    otherwise:
        say ", sealed".
```

### 2. Zastąp obecną definicję Ruins

```inform7
The Ruins are east of the Shrine. "Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[vault door description].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine."
```

**Rezultat:**
- `ruins-door-revealed = false` → opis ruin bez drzwi.
- `ruins-door-revealed = true` i `vault-open = false` → drzwi są sealed.
- `ruins-door-revealed = true` i `vault-open = true` → drzwi są open to the dark.

Pozostałe teksty i mechanika pozostają bez zmian.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6","code_blocks":{"0":{"id":"cvhma4","edited":false,"previewable":false,"preview_language":null},"1":{"id":"0kowjw","edited":false,"previewable":false,"preview_language":null},"2":{"id":"1t4sik","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6","parent_id":"8b8037a0-158f-468f-b5a0-3244c9570702"}
```

## user — 2026-12-15T09:58:29Z

- Message ID: `0fdc01ae-243f-426b-aec0-d2bf42488c0d`
- Node ID: `0fdc01ae-243f-426b-aec0-d2bf42488c0d`
- Parent: `61a56a2b-6835-4099-90f8-053a91386103`
- Children: `41de294c-4f97-4e18-932f-d7bfa0a0e0ad`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
"The Lost Island" by Adri

[ =====================================================
  PART A - GENERIC RULES (work for ANY person)
  PART B - CONTENT (world and per-character texts)
  PART C - DEBUG AND TESTS

  HOW RELATIONSHIPS WORK
  - Each character has six dialogue tiers. A tier opens only when its
	condition is met (see "tier is open for" in Part A).
  - Affection goes from 0 to 10. When one character passes 6 and then 8,
	the other character loses 1 point each time (rivalry).
  - Confession needs affection 8. The rival then becomes indifferent
	(affection below 6) or hostile (affection 6 or more).
  - If BOTH characters reach 10 before any confession, the love triangle
	collapses: both turn hostile, no romance and no final tier are possible,
	and the only ending left is the lonely one.
  ===================================================== ]

Part A - Generic rules

Section 1 - Relationship data

Attitude is a kind of value. The attitudes are friendly, indifferent and hostile.

A person has an attitude.
A person can be romanced or unromanced. A person is usually unromanced.
A person can be familiar or unfamiliar. A person is usually unfamiliar.
A person can be warned or unwarned. A person is usually unwarned.
A person can be fulfilled or unfulfilled. A person is usually unfulfilled.
A person has a number called affection.
A person has a number called talk stage.
A person has a number called progress.
A person has a number called last stage.
A person has a number called drain level.
A person has a thing called favorite gift.
A person has some text called nickname.
A person has some text called affectionate nickname.

The talk partner is a person that varies. The talk partner is Mira.

Tablet-read is a truth state that varies. Tablet-read is false.
Logbook-read is a truth state that varies. Logbook-read is false.
Cove-found is a truth state that varies. Cove-found is false.
Compass-found is a truth state that varies. Compass-found is false.
Page-found is a truth state that varies. Page-found is false.
Triangle-collapse is a truth state that varies. Triangle-collapse is false.
Final-warning-given is a truth state that varies. Final-warning-given is false.

Cartography-level is a number that varies. Cartography-level is 0.
Glyph-level is a number that varies. Glyph-level is 0.
Ancient-level is a number that varies. Ancient-level is 0.
Music-level is a number that varies. Music-level is 0.
Rooms-charted is a number that varies. Rooms-charted is 0.
Glyphs-read is a number that varies. Glyphs-read is 0.
Translations-done is a number that varies. Translations-done is 0.

Manuscript-found is a truth state that varies. Manuscript-found is false.
Manuscript-shown is a truth state that varies. Manuscript-shown is false.
Ancient-phrase-known is a truth state that varies. Ancient-phrase-known is false.
Ruins-door-revealed is a truth state that varies. Ruins-door-revealed is false.
Vault-open is a truth state that varies. Vault-open is false.
Tune-menu-open is a truth state that varies. Tune-menu-open is false.
Dividers-delivered is a truth state that varies. Dividers-delivered is false.
Dividers-returned is a truth state that varies. Dividers-returned is false.
Songbook-returned is a truth state that varies. Songbook-returned is false.
Tablet-translated is a truth state that varies. Tablet-translated is false.
Wall-translated is a truth state that varies. Wall-translated is false.
Logbook-translated is a truth state that varies. Logbook-translated is false.
Manuscript-translated is a truth state that varies. Manuscript-translated is false.

[ Memory flags: unlocked once, never reset between playthroughs. ]
The amulet-memory-unlocked is a truth state that varies.
The sea-glass-memory-unlocked is a truth state that varies.
The dividers-memory-unlocked is a truth state that varies.
The songbook-memory-unlocked is a truth state that varies.

An instrument is a kind of thing.
A thing has a number called difficulty.
A thing has a number called correct tune.
The tune instrument is a thing that varies.

A room can be charted or uncharted. A room is usually uncharted.
A room can be carved or bare. A room is usually bare.
A room can be deciphered or undeciphered. A room is usually undeciphered.

To decide which person is the rival of (P - a person):
	if P is Mira:
		decide on Kael;
	otherwise:
		decide on Mira.

To reveal the hidden path:
	now cove-found is true.

Section 2 - Affection, rivalry and the love triangle

To raise affection of (P - a person) by (N - a number):
	let R be the rival of P;
	increase the affection of P by N;
	if the affection of P is greater than 10:
		now the affection of P is 10;
	if P is unromanced:
		if the affection of P is at least 6 and the drain level of P is less than 1:
			now the drain level of P is 1;
			drain R because of P;
		if the affection of P is at least 8 and the drain level of P is less than 2:
			now the drain level of P is 2;
			drain R because of P;
	settle the love triangle.

To drain (R - a person) because of (P - a person):
	if R is unromanced and the affection of R is greater than 0:
		decrease the affection of R by 1;
		if R is unwarned:
			now R is warned;
			say "[paragraph break][R] glances your way and says nothing. Something between you has cooled a little."

To settle the love triangle:
	if triangle-collapse is false and Mira is unromanced and Kael is unromanced:
		if the affection of Mira is at least 10 and the affection of Kael is at least 10:
			now triangle-collapse is true;
			now the attitude of Mira is hostile;
			now the attitude of Kael is hostile;
			say "[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.";
		otherwise:
			let H be the affection of Mira;
			if the affection of Kael is greater than H:
				now H is the affection of Kael;
			if H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:
				now final-warning-given is true;
				say "[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time."

To update familiarity of (P - a person):
	if P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:
		now P is familiar;
		say "[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]".

To say address of (P - a person):
	if P is familiar:
		say "[affectionate nickname of P]";
	otherwise:
		say "[nickname of P]".

Section 3 - Dialogue tiers and their unlock conditions

To decide whether tier (N - a number) is open for (P - a person):
	if the attitude of P is not friendly:
		decide no;
	if N is greater than the last stage of P:
		decide no;
	if P is Mira:
		if N is 3 and tablet-read is false:
			decide no;
		if N is 4 and page-found is false:
			decide no;
		if N is 5 and Kael is unfamiliar:
			decide no;
		if N is 6 and Mira is unromanced:
			decide no;
	otherwise:
		if N is 4 and compass-found is false:
			decide no;
		if N is 5 and Mira is unfamiliar:
			decide no;
		if N is 6 and Kael is unromanced:
			decide no;
	decide yes.

Section 4 - Talking (numbered choices, chained menus)

Chatting is an action applying to one thing.
Understand "talk to [someone]" as chatting.
Understand "chat with [someone]" as chatting.
Understand "speak to [someone]" as chatting.

Picking is an action applying to one number.
Understand "[number]" as picking.

Check chatting when the noun is yourself:
	say "You mutter something to yourself. It does not help." instead.

Check chatting when the talk stage of the talk partner is not 0:
	say "[The talk partner] is waiting for your answer. Type the number of your choice." instead.

[ A talk starts at the next unfinished tier if it is open. ]
Carry out chatting:
	now the talk partner is the noun;
	let T be the progress of the noun plus 1;
	if tier T is open for the noun:
		now the talk stage of the noun is T;
	otherwise:
		now the talk stage of the noun is 0.

Report chatting:
	if the talk stage of the noun is not 0:
		show the menu for the noun;
	otherwise:
		show the idle line for the noun.

Before going when the talk stage of the talk partner is not 0:
	say "You can't just walk away mid-conversation. Type the number of your choice." instead.

Check picking when the talk stage of the talk partner is 0 and tune-menu-open is false:
	say "There is nothing to choose right now." instead.

Check picking when the number understood is less than 1 or the number understood is greater than 3:
	say "Choose 1, 2 or 3." instead.

[ Runs after the reaction text from part B. It records the finished tier and moves on
  to the next one if its condition is met, otherwise it ends the conversation. ]
To finish the dialogue step:
	now the progress of the talk partner is the talk stage of the talk partner;
	update familiarity of the talk partner;
	let T be the progress of the talk partner plus 1;
	if tier T is open for the talk partner:
		now the talk stage of the talk partner is T;
		say "[paragraph break]";
		show the menu for the talk partner;
	otherwise:
		now the talk stage of the talk partner is 0;
		say "[paragraph break]";
		show the farewell for the talk partner.

Last carry out picking rule:
	if tune-menu-open is true:
		now tune-menu-open is false;
	otherwise:
		finish the dialogue step.

Section 5 - Gifts

Instead of giving something to someone when the attitude of the second noun is not friendly:
	say "[The second noun] does not seem interested in anything you have to offer." instead.

Instead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:
	move the noun to the second noun;
	raise affection of the second noun by 2;
	show the gift reaction for the second noun;
	update familiarity of the second noun.

Section 6 - Confession (the point of no return)

Confessing is an action applying to one thing.
Understand "confess to [someone]" as confessing.
Understand "confess my love to [someone]" as confessing.

Check confessing when the noun is yourself:
	say "That would be a very short conversation." instead.

Check confessing when the noun is romanced:
	say "You have already told [the noun] how you feel." instead.

Check confessing when the attitude of the noun is not friendly:
	say "[The noun] will not even look at you." instead.

Check confessing when the affection of the noun is less than 8:
	say "It is too soon. [The noun] would not understand." instead.

[ The rival reacts: hostile if they were already close, indifferent otherwise. ]
Carry out confessing:
	now the noun is romanced;
	let R be the rival of the noun;
	if the affection of R is at least 6:
		now the attitude of R is hostile;
	otherwise:
		now the attitude of R is indifferent.

Section 7 - Leaving the island (the player chooses when)

Departing is an action applying to nothing.
Understand "sail away" or "sail" or "row away" or "depart" or "leave the island" as departing.

Check departing when the player is not in the Cove:
	say "You would need a boat for that. Perhaps there is one somewhere along the coast." instead.

Check departing when the talk stage of the talk partner is not 0:
	say "Finish the conversation first. Type the number of your choice." instead.

Carry out departing:
	say "This is it. Once you sail, you will not come back. Leave the island for good? ";
	if the player consents:
		conclude the story;
	otherwise:
		say "You step back from the boat. There is still time."

To conclude the story:
	if triangle-collapse is true:
		end the story saying "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if Mira is romanced:
		if Mira is fulfilled:
			end the story finally saying "Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.";
		otherwise:
			end the story finally saying "You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.";
	otherwise if Kael is romanced:
		if Kael is fulfilled:
			end the story finally saying "Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.";
		otherwise:
			end the story finally saying "You and Kael sail away at dawn, his music carrying across the water.";
	otherwise:
		if tablet-read is true or logbook-read is true:
			end the story saying "You leave the island alone, carrying its warning. You will never forget it.";
		otherwise:
			end the story saying "You leave the island alone, and forget it by morning."

Part B - Content

Section 8 - World

The Beach is a room. "You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west."
The Cave is north of the Beach. "The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north."
The Shrine is north of the Cave. "Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls."
The Cliff is east of the Beach. "Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut."
The Cove is below the Cliff. "A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY."
The Tidepools are south of the Beach. "Shallow pools glitter between black rocks. A narrow channel winds on to the south."
The Spring is south of the Tidepools. "A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea."
The Wreck is west of the Beach. "The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck."
The Lighthouse is a room. "The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window."

The iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.
The brass key unlocks the iron door.

Instead of going down when the player is in the Cliff and cove-found is false:
	say "The cliff drops away in sheer rock. You see no way down."

The silver amulet is in the Shrine. "A silver amulet glints in the moss at the foot of the largest stone."
The description of the silver amulet is "A tarnished amulet engraved with the same symbols you saw in the cave."

The sea-glass shard is in the Tidepools. "A shard of green sea-glass catches the light."
The description of the sea-glass shard is "Smooth and green, worn round by the waves."

The weathered compass is in the Spring. "A weathered compass lies half-buried in the sand beneath the water."
The description of the weathered compass is "Scratched initials are worn into the brass back. The needle still swings toward the sea."

Carry out taking the weathered compass:
	now compass-found is true.

The rusted chest is a closed openable container in the Wreck. It is fixed in place.
The brass key is in the rusted chest.
The description of the brass key is "A small brass key, green at the edges."

The writing desk is a supporter in the Lighthouse. It is fixed in place.
The torn journal page is on the writing desk. "A torn journal page lies on the desk."
The description of the torn journal page is "A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast."

Carry out taking the torn journal page:
	now page-found is true.

The logbook is on the writing desk. It is fixed in place.
The description of the logbook is "The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'"

Carry out examining the logbook:
	now logbook-read is true;
	reveal the hidden path.

The stone tablet is in the Shrine. It is fixed in place.
The description of the stone tablet is "You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret."

Carry out examining the stone tablet:
	now tablet-read is true.

The cave wall is in the Cave. It is scenery.
Understand "symbols" or "carvings" or "wall" or "walls" as the cave wall.

Instead of examining the cave wall:
	if tablet-read is true:
		if cove-found is false:
			reveal the hidden path;
			say "With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.";
		otherwise:
			say "The spiral still points east, toward the cliff and the hidden path below it.";
	otherwise:
		say "Spirals and wavy lines wind across the stone. They mean nothing to you yet.";
	translate the cave wall.

The wooden boat is in the Cove. It is scenery.
The description of the wooden boat is "A small wooden boat, patched but sound. Its oars are neatly stowed."

Instead of giving the weathered compass to Kael:
	say "Better to tell Kael where you found it first. Try talking to him."

Instead of giving the torn journal page to Mira:
	say "Mira should hear where you found it first. Try talking to her."

Mira is a woman in the Cave.
The description of Mira is "A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back."

Kael is a man in the Beach.
The description of Kael is "A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax."

When play begins:
	now the favorite gift of Mira is the silver amulet;
	now the favorite gift of Kael is the sea-glass shard;
	now the last stage of Mira is 6;
	now the last stage of Kael is 6;
	now the nickname of Mira is "stranger";
	now the affectionate nickname of Mira is "wanderer";
	now the nickname of Kael is "castaway";
	now the affectionate nickname of Kael is "little tide";
	say "You wake up on a beach with no memory of how you got here.[paragraph break]".

Section 9 - Menus (one phrase for all characters)

To show the menu for (P - a person):
	if P is Mira:
		if the talk stage of Mira is 1:
			say "Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.";
		otherwise if the talk stage of Mira is 2:
			say "Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.";
		otherwise if the talk stage of Mira is 3:
			say "Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.";
		otherwise if the talk stage of Mira is 4:
			say "Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.";
		otherwise if the talk stage of Mira is 5:
			say "Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.";
		otherwise if the talk stage of Mira is 6:
			say "Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.";
	otherwise if P is Kael:
		if the talk stage of Kael is 1:
			say "Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.";
		otherwise if the talk stage of Kael is 2:
			say "Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.";
		otherwise if the talk stage of Kael is 3:
			say "Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.";
		otherwise if the talk stage of Kael is 4:
			say "Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.";
		otherwise if the talk stage of Kael is 5:
			say "Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.";
		otherwise if the talk stage of Kael is 6:
			say "Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time."

Section 10 - Idle lines, farewells, hints and reactions to gifts

To show the idle line for (P - a person):
	if the attitude of P is hostile:
		show the cold shoulder for P;
	otherwise if the attitude of P is indifferent:
		show the distant line for P;
	otherwise if P is Mira:
		if Mira is fulfilled:
			say "Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'";
		otherwise:
			say "Mira smiles. 'I think we've said everything for now.'";
			show the waiting hint for Mira;
			if the affection of Mira is at least 8 and Mira is unromanced:
				say " Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)";
		show the teaching hint for Mira;
	otherwise if P is Kael:
		if Kael is fulfilled:
			say "Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'";
		otherwise:
			say "Kael grins. 'Come find me when you have a new story, [address of Kael].'";
			show the waiting hint for Kael;
			if the affection of Kael is at least 8 and Kael is unromanced:
				say " Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)";
		show the teaching hint for Kael.

To show the cold shoulder for (P - a person):
	if P is Mira:
		say "Mira does not look up from the wall. 'We have nothing more to say to each other.'";
	otherwise if P is Kael:
		say "Kael turns his back and plays a harsh, broken chord."

To show the distant line for (P - a person):
	if P is Mira:
		say "Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.";
	otherwise if P is Kael:
		say "Kael nods without breaking his melody. 'Castaway,' he says, and nothing more."

To show the farewell for (P - a person):
	if the attitude of P is hostile:
		show the cold shoulder for P;
	otherwise if the attitude of P is indifferent:
		show the distant line for P;
	otherwise if P is Mira:
		if the affection of Mira is at least 4:
			say "Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.";
		otherwise:
			say "Mira turns back to the wall and does not look at you again.";
		show the waiting hint for Mira;
	otherwise if P is Kael:
		say "Kael returns to his instrument, and a soft melody drifts across the beach.";
		show the waiting hint for Kael.

[ Tells the player what a locked tier is waiting for. ]
To show the waiting hint for (P - a person):
	let T be the progress of P plus 1;
	if P is Mira:
		if T is 3:
			say " 'I wonder what is written on that tablet in the shrine,' she murmurs.";
		otherwise if T is 4:
			say " 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'";
		otherwise if T is 5:
			say " She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'";
	otherwise if P is Kael:
		if T is 4:
			say " 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'";
		otherwise if T is 5:
			say " He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'"

[ One-time memories unlocked by gifts. ]
To recall the amulet memory:
	if amulet-memory-unlocked is false:
		now amulet-memory-unlocked is true;
		say "[paragraph break]Mira turns the silver amulet over in her fingers. For a moment, her expression changes. 'Someone once fastened something like this around my neck,' she says quietly. 'I remember the warmth of their hands. Not the face, though. That part is gone.'"

To recall the sea-glass memory:
	if sea-glass-memory-unlocked is false:
		now sea-glass-memory-unlocked is true;
		say "[paragraph break]Kael rolls the green shard between his fingers. His gaze drifts towards the sea. 'I used to collect pieces like this with someone,' he says. 'There was a little girl who always chose the green ones. I can almost hear her laughing.' He shakes his head. 'Strange. I cannot remember her face.'"

To recall the dividers memory:
	if dividers-memory-unlocked is false:
		now dividers-memory-unlocked is true;
		say "[paragraph break]Mira studies the brass dividers. 'I remember learning to draw maps when I was very young,' she says. 'Someone showed me how to measure distances and draw coastlines. I can still remember the feeling of trying to make every line perfect.' She pauses, then smiles faintly. 'I wish I could remember more.'"

To recall the songbook memory:
	if songbook-memory-unlocked is false:
		now songbook-memory-unlocked is true;
		say "[paragraph break]Kael turns the pages slowly. A few notes escape his lips before he realises he is humming. 'I know this melody,' he whispers. 'I heard it when I was little. Someone used to play it...' He falls silent, trying to catch the memory. 'I cannot remember who, or where.'"

To show the gift reaction for (P - a person):
	if P is Mira:
		say "Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'";
		recall the amulet memory;
	otherwise if P is Kael:
		say "Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'";
		recall the sea-glass memory.

To show the rival reaction for (P - a person):
	let R be the rival of P;
	if the attitude of R is hostile:
		say "[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.";
	otherwise:
		say "[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again."

Section 11 - Mira's reactions

Carry out picking when the talk partner is Mira and the talk stage of Mira is 1:
	if the number understood is 1:
		say "'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'";
		raise affection of Mira by 1;
	otherwise if the number understood is 2:
		say "She smiles, caught off guard. 'Nobody ever notices.'";
		raise affection of Mira by 2;
	otherwise:
		say "She shrugs and turns back to the wall.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 2:
	if the number understood is 1:
		say "'Really?' She hands you a piece of charcoal. 'Start with the left column.'";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "'I was a cartographer,' she says. 'I think. It is hard to remember.'";
		raise affection of Mira by 1;
	otherwise:
		say "'Funny,' she says flatly.";
		decrease the affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 3:
	if the number understood is 1:
		say "She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.";
		decrease the affection of Mira by 1;
	otherwise:
		say "'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'";
		raise affection of Mira by 1.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 4:
	if the number understood is 1:
		say "'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'";
		raise affection of Mira by 3;
		reveal the hidden path;
	otherwise if the number understood is 2:
		say "'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.";
		raise affection of Mira by 2;
		reveal the hidden path;
	otherwise:
		say "Her face closes like a door. 'Then keep your secrets.'";
		decrease the affection of Mira by 2.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 5:
	if the number understood is 1:
		say "'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'";
		raise affection of Mira by 2;
	otherwise if the number understood is 2:
		say "She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'";
		raise affection of Mira by 3;
	otherwise:
		say "'Of course,' she says coldly. 'It is none of my business.'";
		decrease the affection of Mira by 2.

Carry out picking when the talk partner is Mira and the talk stage of Mira is 6:
	if the number understood is 1:
		say "'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'";
		now Mira is fulfilled;
	otherwise if the number understood is 2:
		say "'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'";
		now Mira is fulfilled;
	otherwise:
		say "She nods, though something dims behind her eyes. 'I understand. I will wait.'"

Report confessing when the noun is Mira:
	say "Mira takes your hand. 'I feel the same, [address of Mira],' she says.";
	show the rival reaction for Mira.

Section 12 - Kael's reactions

Carry out picking when the talk partner is Kael and the talk stage of Kael is 1:
	if the number understood is 1:
		say "'Then we have something in common,' he says, and the grin softens.";
		raise affection of Kael by 1;
	otherwise if the number understood is 2:
		say "He laughs, surprised and pleased. 'Most people just ask me to stop.'";
		raise affection of Kael by 2;
	otherwise:
		say "He shrugs and strums something low and mournful.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 2:
	if the number understood is 1:
		say "He places your fingers on the strings. 'Slowly. Let the sound find you.'";
		raise affection of Kael by 2;
	otherwise if the number understood is 2:
		say "'It was my father's,' he says. 'It points to the sea when I am lost.'";
		raise affection of Kael by 1;
	otherwise:
		say "His golden eyes narrow. 'Careful what you say on my beach.'";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 3:
	if the number understood is 1:
		say "He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'";
		raise affection of Kael by 2;
		reveal the hidden path;
	otherwise if the number understood is 2:
		say "'Fair enough,' he says. 'The tide will wait.'";
		raise affection of Kael by 1;
	otherwise:
		say "He nods slowly, hiding something behind the smile. 'Of course.'";
		decrease the affection of Kael by 2.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 4:
	if the number understood is 1:
		if the player carries the weathered compass:
			move the weathered compass to Kael;
			say "Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'";
			raise affection of Kael by 3;
		otherwise:
			say "'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'";
			raise affection of Kael by 1;
	otherwise if the number understood is 2:
		say "'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'";
		raise affection of Kael by 2;
	otherwise:
		say "His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.";
		decrease the affection of Kael by 2.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 5:
	if the number understood is 1:
		say "'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'";
		raise affection of Kael by 2;
	otherwise if the number understood is 2:
		say "He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.";
		raise affection of Kael by 3;
	otherwise:
		say "His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.";
		decrease the affection of Kael by 1.

Carry out picking when the talk partner is Kael and the talk stage of Kael is 6:
	if the number understood is 1:
		say "He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.";
		now Kael is fulfilled;
	otherwise if the number understood is 2:
		say "You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.";
		now Kael is fulfilled;
	otherwise:
		say "He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished."

Report confessing when the noun is Kael:
	say "Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.";
	show the rival reaction for Kael.

Section 13 - Lessons, skills and practice

[ Skills are taught once affection reaches 6.
  Mira teaches cartography, glyph reading and the ancient language.
  Kael teaches music (clay ocarina, reed pipe, silver flute).
  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]

Learning is an action applying to one topic.
Understand "learn [text]" as learning.
Understand "study [text]" as learning.

Carry out learning:
	if the player's command includes "cartography" or the player's command includes "map" or the player's command includes "maps":
		run the cartography lesson;
	otherwise if the player's command includes "glyph" or the player's command includes "glyphs" or the player's command includes "signs":
		run the glyph lesson;
	otherwise if the player's command includes "ancient" or the player's command includes "language" or the player's command includes "tongue":
		run the ancient lesson;
	otherwise if the player's command includes "music" or the player's command includes "ocarina" or the player's command includes "pipe" or the player's command includes "flute" or the player's command includes "instrument":
		run the music lesson;
	otherwise:
		say "You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you."

To run the cartography lesson:
	if Mira is not in the location:
		say "Only Mira can teach you cartography, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if cartography-level is 0:
		now cartography-level is 1;
		say "Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'";
	otherwise if cartography-level is 1:
		if rooms-charted is less than 4:
			say "'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 2;
			say "Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'";
	otherwise if cartography-level is 2:
		if rooms-charted is less than 8:
			say "'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)";
		otherwise:
			now cartography-level is 3;
			say "Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about maps."

To run the glyph lesson:
	if Mira is not in the location:
		say "Only Mira can teach you to read the old signs, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if glyph-level is 0:
		now glyph-level is 1;
		say "Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'";
	otherwise if glyph-level is 1:
		if glyphs-read is less than 2:
			say "'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 2;
			say "Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'";
	otherwise if glyph-level is 2:
		if glyphs-read is less than 4:
			say "'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)";
		otherwise:
			now glyph-level is 3;
			say "Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the signs."

To run the ancient lesson:
	if Mira is not in the location:
		say "Only Mira can teach you the ancient language, and she is not here.";
	otherwise if the attitude of Mira is not friendly:
		say "Mira will not teach you anything right now.";
	otherwise if the affection of Mira is less than 6:
		say "'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.";
	otherwise if manuscript-shown is false:
		say "'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'";
	otherwise if ancient-level is 0:
		now ancient-level is 1;
		say "'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'";
	otherwise if ancient-level is 1:
		if translations-done is less than 2:
			say "'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)";
		otherwise:
			now ancient-level is 2;
			say "Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'";
	otherwise if ancient-level is 2:
		if translations-done is less than 4:
			say "'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)";
		otherwise:
			now ancient-level is 3;
			say "'Perfect,' Mira breathes. 'You speak it as the keepers did.'";
			settle the ruins door;
	otherwise:
		say "There is nothing left that Mira can teach you about the old tongue."

To run the music lesson:
	if Kael is not in the location:
		say "Only Kael can teach you to play, and he is not here.";
	otherwise if the attitude of Kael is not friendly:
		say "Kael will not teach you anything right now.";
	otherwise if the affection of Kael is less than 6:
		say "'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'";
	otherwise if music-level is 0:
		if the player carries the clay ocarina:
			now music-level is 1;
			say "Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'";
		otherwise:
			say "'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'";
	otherwise if music-level is 1:
		if the player carries the reed pipe:
			now music-level is 2;
			say "He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.";
		otherwise:
			say "'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'";
	otherwise if music-level is 2:
		if the player carries the silver flute:
			now music-level is 3;
			say "Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.";
		otherwise:
			say "'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'";
	otherwise:
		say "'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'"

To settle the ruins door:
	if cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:
		now ruins-door-revealed is true;
		move the stone door to the Ruins;
		say "[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look."

To show the teaching hint for (P - a person):
	if P is Mira and the affection of Mira is at least 6:
		if cartography-level is less than 3 or glyph-level is less than 3:
			say " 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)";
		if manuscript-shown is true and ancient-level is less than 3:
			say " (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)";
	otherwise if P is Kael and the affection of Kael is at least 6:
		if music-level is less than 3:
			say " 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)";
		if Kael carries the glass bottle and the affection of Kael is at least 7:
			say " His hand rests on the glass bottle at his belt, as if he were deciding something."

Checking skills is an action out of world.
Understand "skills" as checking skills.

Carry out checking skills:
	say "Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done]."

Section 14 - Practising the skills

Charting is an action applying to nothing.
Understand "draw map" or "chart" or "chart area" or "map area" as charting.

Check charting when cartography-level is 0:
	say "You have no idea how to chart a place properly. Perhaps someone could teach you." instead.

Check charting when the location is charted:
	say "You have already charted this place." instead.

Carry out charting:
	now the location is charted;
	increase rooms-charted by 1;
	say "You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)";
	if the location is the Wreck and the reed pipe is off-stage:
		move the reed pipe to the Wreck;
		say "[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth."

Deciphering is an action applying to nothing.
Understand "read signs" or "read glyphs" or "read carvings" or "decipher" or "decipher signs" as deciphering.

Check deciphering when glyph-level is 0:
	say "The carvings are only scratches to you. Perhaps someone could teach you to read them." instead.

Check deciphering when the location is bare:
	say "You see nothing carved here." instead.

Check deciphering when the location is deciphered:
	say "You have already read everything carved here." instead.

Check deciphering when the location is the Lighthouse and glyph-level is less than 2:
	say "The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill." instead.

Carry out deciphering:
	now the location is deciphered;
	increase glyphs-read by 1;
	if the location is the Cave:
		say "The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)";
	otherwise if the location is the Shrine:
		say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)";
	otherwise if the location is the Wreck:
		say "Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)";
	otherwise if the location is the Lighthouse:
		say "Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)";
		if the silver flute is off-stage:
			move the silver flute to the Lighthouse;
	otherwise if the location is the Ruins:
		say "The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)"

Playing is an action applying to one thing.
Understand "play [something]" as playing.

Check playing when the noun is not an instrument:
	say "You cannot play that." instead.

Check playing when the player does not carry the noun:
	say "You need to be holding it first." instead.

Check playing when the difficulty of the noun is greater than music-level:
	say "You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet." instead.

Carry out playing:
	if the player is in the Grove:
		now tune-menu-open is true;
		now the tune instrument is the noun.

Report playing:
	if the player is in the Grove:
		say "You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.";
	otherwise:
		say "You play a few notes on [the noun]. The wind carries them away over the island."

Carry out picking when tune-menu-open is true:
	if the number understood is the correct tune of the tune instrument:
		say "The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.";
	otherwise:
		say "The songbird tilts its head and stays silent. Perhaps that was not the right tune."

Before going when tune-menu-open is true:
	now tune-menu-open is false.

Speaking is an action applying to one topic.
Understand "say [text]" as speaking.
Understand "speak [text]" as speaking.

Check speaking when the player is not in the Ruins:
	say "Your voice echoes and fades." instead.

Check speaking when ruins-door-revealed is false:
	say "Your voice echoes and fades." instead.

Check speaking when vault-open is true:
	say "The stone door already stands open." instead.

Check speaking when the player's command does not include "sael ruun varen":
	say "Your words fade, unanswered." instead.

Check speaking when ancient-phrase-known is false:
	say "The words feel empty in your mouth, as if you were repeating a sound without understanding it." instead.

Carry out speaking:
	now vault-open is true.

Report speaking:
	say "As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond."

Section 15 - Expansion new places and things

The Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.

The Grove is west of the Shrine. "Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch."
To say vault door description:
	if vault-open is true:
		say ", open to the dark";
	otherwise:
		say ", sealed".
The Ruins are east of the Shrine. "Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[vault door description].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine."
The Vault is east of the Ruins. "A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient."

Before going east when the player is in the Ruins and vault-open is false:
	say "Only solid wall lies that way." instead.

The songbird is in the Grove. It is scenery.
The description of the songbird is "A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune."

The stone door is a thing. It is scenery.
The description of the stone door is "A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you."

Instead of opening the stone door when vault-open is false:
	say "The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you."

Instead of pushing the stone door when vault-open is false:
	say "You throw your weight against the stone door. It does not move at all."

Instead of pulling the stone door when vault-open is false:
	say "There is nothing to grip. The stone door does not move."

The clay ocarina is an instrument in the Shrine. "A clay ocarina rests on a flat stone."
The description of the clay ocarina is "A palm-sized clay ocarina with four finger holes, glazed the color of the sea."
The difficulty of the clay ocarina is 1.
The correct tune of the clay ocarina is 2.

The reed pipe is an instrument.
The initial appearance of the reed pipe is "A reed pipe lies wrapped in oilcloth beneath the keel."
The description of the reed pipe is "A shepherd's reed pipe of seven hollow tubes, bound with waxed thread."
The difficulty of the reed pipe is 2.
The correct tune of the reed pipe is 3.

The silver flute is an instrument.
The initial appearance of the silver flute is "A silver flute lies wrapped in cloth behind a loose stone."
The description of the silver flute is "A slender silver flute, tarnished but sound. Delicate glyphs run along its length."
The difficulty of the silver flute is 3.
The correct tune of the silver flute is 1.

The brass dividers are in the Lighthouse.
The initial appearance of the brass dividers is "A pair of brass dividers lies in the dust beneath the window."
The description of the brass dividers is "A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg."

The worn songbook is in the Ruins. "A worn songbook lies half-buried in the rubble, its pages stiff with damp."
The description of the worn songbook is "A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line."

The glass bottle is a closed openable container. It is carried by Kael.
The description of the glass bottle is "A small bottle of thick green glass, stoppered with wax."
The manuscript is in the glass bottle.
The description of the manuscript is "A brittle sheet covered in dense, flowing script. It is clearly very old."

Carry out taking the manuscript:
	now manuscript-found is true.

Instead of asking Kael for the glass bottle when Kael carries the glass bottle:
	if the attitude of Kael is not friendly:
		say "Kael will not even look at you.";
	otherwise if the affection of Kael is less than 7:
		say "Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'";
	otherwise:
		move the glass bottle to the player;
		say "Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands."

Instead of showing the manuscript to Mira when the player carries the manuscript:
	if the attitude of Mira is not friendly:
		say "Mira will not even look at it.";
	otherwise if manuscript-shown is true:
		say "Mira has already studied the manuscript.";
	otherwise:
		now manuscript-shown is true;
		say "Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'"

Report examining the manuscript when ancient-level is 0:
	say "You cannot read a word of it. Perhaps Mira would recognize the script."

Report examining the manuscript when ancient-level is at least 1:
	if manuscript-translated is false:
		now manuscript-translated is true;
		increase translations-done by 1;
	now ancient-phrase-known is true;
	say "The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory."

Report examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:
	now tablet-translated is true;
	increase translations-done by 1;
	say "With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'"

Report examining the logbook when ancient-level is at least 1 and logbook-translated is false:
	now logbook-translated is true;
	increase translations-done by 1;
	say "Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten."

To translate the cave wall:
	if ancient-level is at least 1 and wall-translated is false:
		now wall-translated is true;
		increase translations-done by 1;
		say "[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'"

Instead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:
	move the brass dividers to Mira;
	now dividers-returned is true;
	raise affection of Mira by 3;
	say "Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'Where did you find these?' She laughs, and her eyes shine. 'Thank you.'";
	recall the dividers memory;
	update familiarity of Mira.

Instead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:
	move the worn songbook to Kael;
	now songbook-returned is true;
	raise affection of Kael by 3;
	say "Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'";
	recall the songbook memory;
	update familiarity of Kael.

[ =====================================================
  STAGE 2 - SECOND PLAYTHROUGH
  BLOCK 1: paste as a new section directly above "Part C - Debug and tests".
  BLOCK 2: paste at the very end of the file (debug and tests).
  The two flag lines and the change to "To conclude the story" are
  described in the chat message, not in this file.
  ===================================================== ]

[ ---------- BLOCK 1 ---------- ]

Section 16 - Second playthrough

[ What is reset: relationship progress and the NPCs' memory of the player.
  What is kept: inventory, items held by NPCs, memory flags, skill levels,
  practice counters, translated texts, and everything the player knows about the island. ]

To reset relationships of (P - a person):
	now the affection of P is 0;
	now the attitude of P is friendly;
	now P is unromanced;
	now P is unfamiliar;
	now P is unwarned;
	now P is unfulfilled;
	now the talk stage of P is 0;
	now the progress of P is 0;
	now the drain level of P is 0.

To begin the second playthrough:
	if triangle-collapse is true:
		say "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if tablet-read is true or logbook-read is true:
		say "You leave the island alone, carrying its warning.";
	otherwise:
		say "You leave the island alone.";
	now first-playthrough-complete is true;
	now second-playthrough is true;
	reset relationships of Mira;
	reset relationships of Kael;
	now triangle-collapse is false;
	now final-warning-given is false;
	now manuscript-shown is false;
	now tune-menu-open is false;
	now the talk partner is Mira;
	move Mira to the Cave;
	move Kael to the Beach;
	move the player to the Beach;
	say "[paragraph break]The boat should have carried you home. Instead, the water folds back on itself, the horizon slips sideways, and the oars turn heavy in your hands. When the dizziness passes, you are lying on cold pebbles, with gulls wheeling overhead and the same grey tide at your feet.[paragraph break]You remember everything. Every conversation, every gift, every lesson. But when you sit up and look along the beach, the man with the instrument glances at you the way one looks at a stranger, and from the cave comes the faint scratch of charcoal on stone. Neither of them knows your name. You will have to earn it again.[paragraph break]";
	try looking.




Part C - Debug and tests (remove before release)

Checking mood is an action out of world.
Understand "mood" as checking mood.

Carry out checking mood:
	say "Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]";
	say "Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]";
	say "Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if]."

Test mira-route with "north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes".
Test kael-route with "south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes".
Test triangle with "south / take shard / south / take compass / north / north / north / north / take amulet / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes".
Test alone with "talk to kael / 3 / 3 / 1 / east / down / sail away / yes".
Test lore-alone with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes".
Test logbook-route with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes".
Test hidden-cove with "east / down / sail away / mood".
Test no-return with "north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west".
Test gated with "north / talk to mira / 2 / 1 / talk to mira / mood".
Test too-soon with "north / talk to mira / 2 / confess to mira / mood".
Test bad-choices with "north / talk to mira / 3 / 3 / mood".
Test nickname with "north / talk to mira / 2 / 1 / mood".
Test ruins-route with "south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / north / north / take amulet / take ocarina / south / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / take dividers / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / east / east / take songbook / examine door / say sael ruun varen / east / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes".
Test lesson-locked with "north / talk to mira / 2 / 1 / learn cartography / skills".
Test hidden-things with "learn cartography / draw map / play ocarina / say sael ruun varen".

Checking memories is an action out of world.
Understand "memories" as checking memories.

Carry out checking memories:
	say "Amulet memory: [if amulet-memory-unlocked is true]unlocked[otherwise]locked[end if]. Sea-glass memory: [if sea-glass-memory-unlocked is true]unlocked[otherwise]locked[end if]. Dividers memory: [if dividers-memory-unlocked is true]unlocked[otherwise]locked[end if]. Songbook memory: [if songbook-memory-unlocked is true]unlocked[otherwise]locked[end if]."

Test memory-amulet with "north / north / take amulet / south / give amulet to mira / memories / mood".
Test memory-shard with "south / take shard / north / give shard to kael / memories / mood".
Test memory-dividers with "west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take dividers / south / west / north / give dividers to mira / memories / mood".
Test memory-songbook with "north / north / east / take songbook / west / south / south / give songbook to kael / memories / mood".
[ ---------- BLOCK 2 ---------- ]

Checking cycle is an action out of world.
Understand "cycle" as checking cycle.

Carry out checking cycle:
	say "First playthrough complete: [if first-playthrough-complete is true]yes[otherwise]no[end if]. Second playthrough: [if second-playthrough is true]yes[otherwise]no[end if]."

Test second-cycle with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / cycle / mood / memories / skills".
Test second-cycle-ends with "north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / east / down / sail away / yes".
Test second-cycle-items with "south / take shard / north / give shard to kael / memories / north / north / examine tablet / south / examine wall / south / east / down / sail away / yes / memories / mood / talk to kael".
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T09:58:33Z

- Message ID: `41de294c-4f97-4e18-932f-d7bfa0a0e0ad`
- Node ID: `41de294c-4f97-4e18-932f-d7bfa0a0e0ad`
- Parent: `0fdc01ae-243f-426b-aec0-d2bf42488c0d`
- Children: `73d58044-a327-4071-8d88-1704bfc1842d`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Auditing the code","content":"I’m checking compilation, variable declarations, and story flow. The main issues are undeclared playthrough flags and an unreachable second-playthrough routine; the first ending still terminates instead of invoking it.","chunks":[],"finished":true},{"summary":"Audited the code","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"6e2a6ea7-5489-4a30-84d7-6e5cbfa1c20a"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Auditing the code","content":"I’m checking compilation, variable declarations, and story flow. The main issues are undeclared playthrough flags and an unreachable second-playthrough routine; the first ending still terminates instead of invoking it.","chunks":[],"finished":true},{"summary":"Audited the code","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"6e2a6ea7-5489-4a30-84d7-6e5cbfa1c20a"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"6e2a6ea7-5489-4a30-84d7-6e5cbfa1c20a"}
```

## assistant — 2026-12-15T09:58:36Z

- Message ID: `73d58044-a327-4071-8d88-1704bfc1842d`
- Node ID: `73d58044-a327-4071-8d88-1704bfc1842d`
- Parent: `41de294c-4f97-4e18-932f-d7bfa0a0e0ad`
- Children: `8df55f3b-9599-4f72-b172-dc99cb753aa1`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"79708a95-3a94-49a8-9a21-d66fb2c3a3b6"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"79708a95-3a94-49a8-9a21-d66fb2c3a3b6"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"aa9e81a4-26af-4472-a718-0a5d9aaea374"}
```

## assistant — 2026-12-15T09:59:17Z

- Message ID: `8df55f3b-9599-4f72-b172-dc99cb753aa1`
- Node ID: `8df55f3b-9599-4f72-b172-dc99cb753aa1`
- Parent: `73d58044-a327-4071-8d88-1704bfc1842d`
- Children: `d74ddaae-696f-4e9b-ab96-0cfa3a6929ec`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Continuing the audit","content":"I’m also checking whether the transition preserves intended state. The reset routine only changes selected variables, so prior discoveries and inventories persist, but the second run remains unreachable until the first ending explicitly calls it.","chunks":[],"finished":true},{"summary":"Flagging the remaining logic","content":"I’m seeing one more flow problem: after the second run, solitary departures need a final ending rather than restarting indefinitely. I’m also noting the Shrine description still reveals the keeper’s grave prematurely, undermining the intended discovery.","chunks":[],"finished":true},{"summary":"Polishing the ending flow","content":"I’m checking the remaining narrative risks: the Shrine text still reveals too much, and the second run needs a distinct final branch. I’m also verifying that retained discoveries don’t conflict with reset relationships or progression.","chunks":[],"finished":true},{"summary":"Continued auditing, flagged remaining logic, and polished ending flow","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"0421e9db-a1ae-4910-bfa9-d7777f8e9b5d"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Continuing the audit","content":"I’m also checking whether the transition preserves intended state. The reset routine only changes selected variables, so prior discoveries and inventories persist, but the second run remains unreachable until the first ending explicitly calls it.","chunks":[],"finished":true},{"summary":"Flagging the remaining logic","content":"I’m seeing one more flow problem: after the second run, solitary departures need a final ending rather than restarting indefinitely. I’m also noting the Shrine description still reveals the keeper’s grave prematurely, undermining the intended discovery.","chunks":[],"finished":true},{"summary":"Polishing the ending flow","content":"I’m checking the remaining narrative risks: the Shrine text still reveals too much, and the second run needs a distinct final branch. I’m also verifying that retained discoveries don’t conflict with reset relationships or progression.","chunks":[],"finished":true},{"summary":"Continued auditing, flagged remaining logic, and polished ending flow","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"0421e9db-a1ae-4910-bfa9-d7777f8e9b5d"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"0421e9db-a1ae-4910-bfa9-d7777f8e9b5d"}
```

## assistant — 2026-12-15T09:59:17Z

- Message ID: `d74ddaae-696f-4e9b-ab96-0cfa3a6929ec`
- Node ID: `d74ddaae-696f-4e9b-ab96-0cfa3a6929ec`
- Parent: `8df55f3b-9599-4f72-b172-dc99cb753aa1`
- Children: `d93873cb-5664-4639-b744-dc23df271f78`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 38s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 38s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"fee0597f-f45a-4a85-9246-6bc88c174078"}
```

## assistant — 2026-12-15T09:58:36Z

- Message ID: `d93873cb-5664-4639-b744-dc23df271f78`
- Node ID: `d93873cb-5664-4639-b744-dc23df271f78`
- Parent: `d74ddaae-696f-4e9b-ab96-0cfa3a6929ec`
- Children: `cf0e47dc-cecd-436c-b119-a2e8cbc8efb8`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
# Audyt aktualnej wersji – szczególnie drugie przejście

Ta wersja zawiera już procedurę resetowania relacji i rozpoczęcia drugiego przejścia. Kierunek jest dobry, ale **mechanizm drugiego przejścia nie jest jeszcze podłączony do zakończenia pierwszego**. W obecnej postaci testy `second-cycle` i `second-cycle-items` nie mogą zadziałać zgodnie z zamierzeniem.

Znalazłem też kilka problemów, które warto poprawić przed dalszą rozbudową. Poniżej rozdzielam błędy blokujące działanie od kwestii projektowych.

## 1. Błędy blokujące drugie przejście

### 1.1. Brakuje deklaracji dwóch zmiennych

W Section 16 i w teście `cycle` używasz:

```inform7
first-playthrough-complete
second-playthrough
```

Nie zadeklarowałeś ich jednak w Section 1.

Dodaj w Section 1:

```inform7
First-playthrough-complete is a truth state that varies. First-playthrough-complete is false.
Second-playthrough is a truth state that varies. Second-playthrough is false.
```

Bez tego Inform 7 nie rozpozna tych zmiennych.

### 1.2. `begin the second playthrough` nigdy nie jest wywoływane

<badge color="danger">Najważniejszy problem</badge>

Masz procedurę:

```inform7
To begin the second playthrough:
```

ale nigdzie jej nie uruchamiasz.

Obecna procedura `conclude the story` nadal kończy grę przez `end the story`. Nie ma w niej przejścia do nowej rozgrywki.

W konsekwencji:
- gracz odpływa;
- gra się kończy;
- Section 16 nie zostaje wykonana;
- `first-playthrough-complete` i `second-playthrough` nie zostają ustawione;
- testy drugiego przejścia nie mogą potwierdzić oczekiwanego działania.

**Potrzebna jest zmiana w `To conclude the story`.** Nie wystarczy samo dodanie Section 16.

### 1.3. Procedura drugiego przejścia nie rozróżnia sposobu ukończenia pierwszego

W `begin the second playthrough` masz:

```inform7
now first-playthrough-complete is true;
now second-playthrough is true;
```

Te instrukcje wykonują się zawsze, gdy procedura zostanie wywołana.

Nie ma sprawdzenia, czy pierwsze przejście zostało ukończone samotnym odejściem w wymaganych okolicznościach.

Warto przenieść odpowiedzialność za sprawdzenie warunku do `conclude the story`, a procedurę `begin the second playthrough` traktować jako wykonującą już zatwierdzone przejście.

---

## 2.4. Drugie przejście nie ma zabezpieczenia przed kolejnym cyklem

Nawet po podłączeniu procedury do `conclude the story` trzeba uwzględnić, że gracz może odpłynąć samotnie również w drugim przejściu.

Jeżeli każde samotne odejście uruchomi `begin the second playthrough`, gracz będzie rozpoczynał kolejne cykle bez końca.

Potrzebny jest podział:

| Stan | Samotne odejście |
|---|---|
| Pierwsze przejście | Uruchamia drugie przejście |
| Drugie przejście, bez spełnienia warunków finału | Zwykłe zakończenie drugiego przejścia |
| Drugie przejście, spełnione warunki finału | Ostateczne zakończenie z Mirą i Kaelem |

Ostatni wiersz nie ma jeszcze implementacji. W aktualnym kodzie nie istnieje również żadna flaga potwierdzająca odkrycie grobu, zebranie fragmentów fotografii ani złożenie zdjęcia.

---

## 3. Reset i zachowywanie stanu

### 3.1. Co resetujesz prawidłowo

Procedura:

```inform7
To reset relationships of (P - a person):
    now the affection of P is 0;
    now the attitude of P is friendly;
    now P is unromanced;
    now P is unfamiliar;
    now P is unwarned;
    now P is unfulfilled;
    now the talk stage of P is 0;
    now the progress of P is 0;
    now the drain level of P is 0.
```

Jest zgodna z założeniem drugiego przejścia.

Resetuje:
- zażyłość;
- nastawienie;
- status romansu;
- znajomość;
- ostrzeżenia;
- spełnienie osobistych historii;
- aktywny dialog i postęp rozmów;
- poziom naliczonych kar rywalizacji.

Nie resetuje:
- umiejętności;
- liczników ćwiczeń;
- przedmiotów;
- wspomnień;
- postępu tłumaczenia.

To właściwy podział.

### 3.2. Co pozostaje zachowane

<badge color="success">Zgodne z projektem</badge>

W `begin the second playthrough` nie resetujesz:
- `Cartography-level`;
- `Glyph-level`;
- `Ancient-level`;
- `Music-level`;
- `Rooms-charted`;
- `Glyphs-read`;
- `Translations-done`;
- czterech flag wspomnień;
- przedmiotów w ekwipunku;
- przedmiotów znajdujących się u NPC.

To dobrze. Szczególnie ważne jest, że nie przenosisz Brass Dividers i Worn Songbook z powrotem do świata. Jeżeli Mira i Kael otrzymali te przedmioty, nadal będą je posiadali.

### 3.3. Flagi, które pozostają zachowane, ale wymagają świadomej decyzji

Nie resetujesz:

- `Tablet-read`;
- `Logbook-read`;
- `Cove-found`;
- `Compass-found`;
- `Page-found`;
- `Ruins-door-revealed`;
- `Vault-open`;
- `Ancient-phrase-known`;
- flag tłumaczeń;
- flag znalezienia i oddania przedmiotów.

Zgodnie z opisem drugiego przejścia jest to logiczne: bohater pamięta wyspę i zachowuje wiedzę.

Jednak trzeba pamiętać o konsekwencji: gracz może od razu korzystać z wcześniej odblokowanych dróg i tekstów. Nie będzie musiał ponownie odkrywać wszystkich lokacji.

**Moja rekomendacja: pozostawić te flagi bez resetu.** To realizuje zasadę, że drugie przejście jest kontynuacją wiedzy bohatera, a nie zwykłym rozpoczęciem gry od zera.

---

## 4. Problem fabularny nadal obecny w kodzie

### Inskrypcja w Shrine

Wciąż znajduje się tam:

```inform7
otherwise if the location is the Shrine:
    say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)";
```

To trzeba zmienić.

Wzmianka o grobie jest bezpośrednim zapowiedzeniem finałowego odkrycia. Co więcej, sugeruje, że grób znajduje się właśnie w Shrine.

Proponuję zastąpić cały tekst:

```inform7
otherwise if the location is the Shrine:
    say "Beneath the moss, the standing stones carry the same signs, arranged in a ring. They describe an old rite performed by the island's first keepers, though much of the meaning has been worn away. (Places read: [glyphs-read].)";
```

Zachowuje to:
- funkcję miejsca jako źródła wiedzy;
- powiązanie ze starożytnym językiem;
- tajemnicę pierwszych strażników wyspy.

Nie zdradza natomiast grobu ani jego właściciela.

---

## 5. Brak nowych dialogów drugiego przejścia

To istotny brak względem założeń fabularnych.

Wszystkie obecne menu w Section 9 są identyczne dla obu przejść. Po resecie relacji Mira i Kael zachowują się tak, jakby gracz był zupełnie nową osobą, ale nie ma żadnych dodatkowych reakcji na jego wiedzę.

Brakuje między innymi:
- prób udowodnienia, że już się znają;
- reakcji na używanie wcześniejszych przezwisk;
- dialogów o przedmiotach, które NPC nadal posiadają;
- reakcji na umiejętności, które bohater zachował;
- subtelnego déjà vu i nieufności;
- możliwości nawiązania do wcześniejszych rozmów bez natychmiastowego przekonania NPC.

Nie proponuję zastępować dotychczasowych dialogów. Najbezpieczniej będzie rozbudować `show the menu for (P - a person)` o warunki `second-playthrough is true`, a w pierwszym przejściu pozostawić dotychczasowe teksty bez zmian.

Przykładowo:

```inform7
if second-playthrough is true:
    [menu drugiego przejścia]
otherwise:
    [dotychczasowe menu]
```

Trzeba przy tym uważać, aby nowe teksty nie zdradziły wspólnego ojca.

## 6. Dodatkowe problemy i uwagi

| Element | Ocena | Komentarz |
|---|---|---|
| `vault door description` | <badge color="success">Poprawione</badge> | Wydzielenie warunku do osobnej frazy rozwiązuje poprzedni błąd z zagnieżdżonym `[if]`. |
| `manuscript-shown` | <badge color="success">Celowe</badge> | Reset pozwala Mirze ponownie zobaczyć manuskrypt i zareagować na niego bez pamiętania poprzedniej rozgrywki. |
| `last stage` | <badge color="success">Zachować</badge> | Wartość 6 pozostaje prawidłowa w drugim przejściu. |
| `talk partner` | <badge color="success">Zachować</badge> | Ponowne ustawienie Miry jako domyślnego rozmówcy jest prawidłowe. |
| Pozycje NPC | <badge color="success">Poprawnie</badge> | Mira wraca do Cave, Kael do Beach. |
| `Dividers-delivered` | <badge color="warning">Niepotrzebna</badge> | Nie widać obecnie zastosowania tej flagi. |
| `Manuscript-found` | <badge color="warning">Do sprawdzenia</badge> | Jest ustawiana przy podnoszeniu manuskryptu, ale nie wpływa na dalsze warunki. |
| Dialogi drugiego przejścia | <badge color="danger">Brak</badge> | Nie ma jeszcze osobnych reakcji NPC. |
| Finał z fotografią | <badge color="danger">Brak</badge> | Nie ma lokacji, fragmentów zdjęcia ani warunków zakończenia. |

## 7. Kolejność poprawek

Proponuję następującą kolejność:

1. Zadeklarować `first-playthrough-complete` i `second-playthrough`.
2. Przebudować `conclude the story`, aby samotne odejście uruchamiało drugie przejście tylko po pierwszym ukończeniu.
3. Dodać zabezpieczenie przed uruchomieniem trzeciego przejścia.
4. Usunąć przedwczesną wzmiankę o grobie w Shrine.
5. Dodać nowe dialogi drugiego przejścia.
6. Dodać osobny system warunków finału.
7. Dopiero wtedy zaktualizować i uruchomić testy.

## 8. Ważna uwaga o testowaniu

Nie mam w tej rozmowie uruchomionego kompilatora Inform 7, dlatego nie będę twierdził, że cały kod kompiluje się poprawnie. Audyt powyżej wskazuje problemy widoczne w strukturze i logice programu. Po wprowadzeniu zmian trzeba sprawdzić wynik kompilacji, a następnie wykonać testy w środowisku Inform 7.

**Podsumowanie:** obecny kod pierwszego przejścia w dużej mierze zachowuje uzgodnioną mechanikę. Sekcja drugiego przejścia jest dobrym początkiem, ale na razie stanowi niepodłączony mechanizm resetu, a nie kompletny New Game Plus.

**Następny krok proponuję bardzo konkretny:** poprawić `conclude the story` i podłączyć drugie przejście, nie zmieniając istniejących dialogów, mechaniki rywalizacji ani zakończeń romantycznych pierwszego przejścia.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"view_state":{},"code_blocks":{"0":{"id":"fenafh","edited":false,"previewable":false,"preview_language":null},"1":{"id":"6qi39i","edited":false,"previewable":false,"preview_language":null},"2":{"id":"gkygw8","edited":false,"previewable":false,"preview_language":null},"3":{"id":"27inb4","edited":false,"previewable":false,"preview_language":null},"4":{"id":"461d3k","edited":false,"previewable":false,"preview_language":null},"5":{"id":"eekukb","edited":false,"previewable":false,"preview_language":null},"6":{"id":"e4o3uq","edited":false,"previewable":false,"preview_language":null},"7":{"id":"4k7cs9","edited":false,"previewable":false,"preview_language":null}},"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null}],"resolved_model_slug":"gpt-6","model_slug":"gpt-6","parent_id":"d74ddaae-696f-4e9b-ab96-0cfa3a6929ec"}
```

## user — 2026-12-15T10:04:16Z

- Message ID: `cf0e47dc-cecd-436c-b119-a2e8cbc8efb8`
- Node ID: `cf0e47dc-cecd-436c-b119-a2e8cbc8efb8`
- Parent: `d93873cb-5664-4639-b744-dc23df271f78`
- Children: `a5cc4cbc-3124-4a1f-a326-d604cbb44e4d`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
zrób to
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T10:04:22Z

- Message ID: `a5cc4cbc-3124-4a1f-a326-d604cbb44e4d`
- Node ID: `a5cc4cbc-3124-4a1f-a326-d604cbb44e4d`
- Parent: `cf0e47dc-cecd-436c-b119-a2e8cbc8efb8`
- Children: `3dfbddbf-3aae-4527-b4a2-3ad7cd02fbda`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"b93836e6-3bac-4ca1-9feb-d6d620eef07a"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"b93836e6-3bac-4ca1-9feb-d6d620eef07a"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"6373eb81-f635-430c-84aa-c8b1ed1703ec"}
```

## assistant — 2026-12-15T10:04:40Z

- Message ID: `3dfbddbf-3aae-4527-b4a2-3ad7cd02fbda`
- Node ID: `3dfbddbf-3aae-4527-b4a2-3ad7cd02fbda`
- Parent: `a5cc4cbc-3124-4a1f-a326-d604cbb44e4d`
- Children: `3e1f89ed-ef09-4b53-8cab-ead23cbde951`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Reviewed Lost Island source, code sections, ordering, and audit scope decisions","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"f8e18899-928d-4f22-a922-40189b3067fa"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Reviewed Lost Island source, code sections, ordering, and audit scope decisions","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"f8e18899-928d-4f22-a922-40189b3067fa"}
```

### Original message metadata

```json
{"tool_icons":["/images/ecosystem/apps/personal_context/icon.png"],"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"43f173fd-81fe-470f-abed-282a379769b9"}
```

## assistant — 2026-12-15T10:04:40Z

- Message ID: `3e1f89ed-ef09-4b53-8cab-ead23cbde951`
- Node ID: `3e1f89ed-ef09-4b53-8cab-ead23cbde951`
- Parent: `3dfbddbf-3aae-4527-b4a2-3ad7cd02fbda`
- Children: `b25d5115-18c1-4389-9c14-23005434d8a3`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 23s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 23s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"3dfbddbf-3aae-4527-b4a2-3ad7cd02fbda"}
```

## assistant — 2026-12-15T10:04:32Z

- Message ID: `b25d5115-18c1-4389-9c14-23005434d8a3`
- Node ID: `b25d5115-18c1-4389-9c14-23005434d8a3`
- Parent: `3e1f89ed-ef09-4b53-8cab-ead23cbde951`
- Children: `e8380d8d-debf-41c3-8149-07ed75552f11`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
# The Lost Island – audyt kodu i logiki gry

Przeprowadzę audyt w kolejności od problemów technicznych i mechanicznych, przez ścieżki fabularne, aż po przygotowanie drugiego przejścia i prawdziwego zakończenia.

Najważniejszy wniosek na początek: **obecna wersja ma już fundamenty potrzebne do rozbudowy, ale nie jest jeszcze gotowa na drugie przejście**. Nie warto dopisywać finału, zanim nie uporządkujemy zarządzania stanem gry. W przeciwnym razie restart może przypadkowo wyzerować przedmioty, umiejętności i wspomnienia, które mają zostać zachowane.

Audyt poniżej rozdziela:
- problemy obecnej implementacji;
- ryzyka wynikające z kolejności reguł Inform 7;
- elementy, które trzeba zaprojektować przed dodaniem New Game+;
- testy, które powinny potwierdzać poprawność działania.

## 1. Najważniejszy problem: zarządzanie stanem gry

<badge color="danger">Priorytet krytyczny</badge>

Obecny kod jest napisany z myślą o jednym przejściu. Wprowadzenie drugiego przejścia przez zwykłe ponowne uruchomienie gry byłoby ryzykowne.

W szczególności problematyczne są początkowe reguły `When play begins`, które ustawiają wartości początkowe postaci, przedmiotów i dialogów. Jeśli zostaną wykonane ponownie, mogą nadpisać stan, który powinien przetrwać.

### Co musi zostać zachowane?

| Element | Po samotnym odejściu |
|---|---|
| Przedmioty znalezione przez gracza | Zachowane |
| Przedmioty podarowane NPC | Pozostają u NPC |
| Odblokowane wspomnienia | Zachowane |
| Poziomy umiejętności | Zachowane |
| Postęp umiejętności | Zachowany |
| Zażyłość z Mirą i Kaelem | Reset |
| Status romansu | Reset |
| Nastawienie NPC | Reset |
| Postęp rozmów | Reset |
| Pamięć NPC o bohaterze | Reset |
| Odkryte sekrety i historia wyspy | Wymaga rozdzielenia na trwałe i tymczasowe |

**Moja rekomendacja:** wprowadzić osobny zestaw zmiennych określających stan drugiego przejścia, zamiast próbować wykorzystywać te same flagi do dwóch różnych celów.

Przykładowo:

```inform7
The first journey completed is a truth state that varies.
The second journey begun is a truth state that varies.
The final mystery revealed is a truth state that varies.
```

Do tego należy dodać oddzielne procedury:
- inicjalizującą pierwsze przejście;
- przygotowującą drugie przejście;
- sprawdzającą warunki prawdziwego zakończenia.

Nie należy umieszczać całej inicjalizacji w jednej regule `When play begins`, jeśli jej część ma być wykonywana tylko raz.

Ważne: Inform 7 nie powinien być traktowany tak, jakby ponowne rozpoczęcie historii automatycznie zachowywało dowolny stan zmiennych. Trzeba świadomie zaprojektować przejście między rozgrywkami i sprawdzić, jak dana metoda restartu wpływa na stan świata.

## 2. Mechanika relacji i trójkąta miłosnego

<badge color="success">Zachować obecną mechanikę</badge>

Obecny system ma kilka istotnych elementów:

- zażyłość rośnie do maksymalnie 10;
- od określonych progów pojawia się obniżanie zażyłości rywala;
- przy odpowiednich wartościach pojawiają się ostrzeżenia;
- wyznanie wymaga odpowiedniej zażyłości;
- postać może zareagować wrogością;
- osiągnięcie określonych warunków przez obie postacie prowadzi do załamania trójkąta.

Nie widzę powodu, żeby tę mechanikę zmieniać na potrzeby drugiego przejścia.

Wręcz przeciwnie: drugie przejście powinno być interesujące właśnie dlatego, że bohater pamięta konsekwencje swoich wcześniejszych decyzji, ale nadal musi mierzyć się z tymi samymi mechanizmami relacji.

### Ryzyko: `raise affection`

W obecnej implementacji podnoszenie zażyłości może uruchomić kilka progów podczas jednego wywołania.

Przykładowo, jeżeli wartość wzrośnie z 5 do 9, mogą zostać wykonane zarówno konsekwencje progu 6, jak i 8.

To nie musi być błąd. Należy jednak przetestować:
1. Czy rywal traci dokładnie tyle punktów, ile powinien.
2. Czy ostrzeżenie pojawia się tylko raz.
3. Czy załamanie trójkąta nie jest uruchamiane kilkukrotnie.
4. Czy status `hostile` nie jest przypadkowo nadpisywany przez późniejszą aktualizację zażyłości.

Szczególnie ważny jest ostatni punkt: `update familiarity` i `raise affection` nie powinny nieświadomie przywracać przyjaznego nastawienia postaci, która wcześniej stała się wroga.

### Testy, których brakuje

- Skok zażyłości z 5 do 9.
- Skok z 7 do 10.
- Obie postacie osiągają wysoką zażyłość.
- Jedna postać jest wroga, druga osiąga próg wyznania.
- Wyznanie przy zażyłości 8 i poniżej 6 u rywala.
- Próba ponownego wyznania.
- Próba zdobycia romansu po załamaniu trójkąta.

Nie należy usuwać żadnych z tych konsekwencji w New Game+.

## 3. Prezenty i wspomnienia

<badge color="success">Konstrukcja zgodna z założeniami</badge>

Cztery wspomnienia są rozdzielone od siebie i mają osobne flagi:

- `amulet-memory-unlocked`
- `sea-glass-memory-unlocked`
- `dividers-memory-unlocked`
- `songbook-memory-unlocked`

To dobre rozwiązanie. Każde wspomnienie może zostać odblokowane niezależnie i tylko raz.

### Ocena scen

| Przedmiot | Ocena | Uwagi |
|---|---|---|
| Silver Amulet | Dobra | Wspomnienie osobiste, bez rozpoznania osoby |
| Green Sea Glass | Dobra | Wspomnienie dziewczynki nie ujawnia jej tożsamości |
| Brass Dividers | Dobra | Wspomnienie nauki rysowania map nie identyfikuje nauczyciela |
| Worn Songbook | Dobra | Melodia pozostaje nierozpoznana |

Najważniejsze: sceny nie zdradzają wspólnego ojca Miry i Kaela. To należy zachować.

### Ważna kontrola

Flaga wspomnienia powinna być ustawiana niezależnie od tego, czy przedmiot zostanie później zabrany NPC.

W drugim przejściu:
- przedmiot powinien nadal należeć do NPC;
- wspomnienie powinno być już odblokowane;
- ponowne wręczenie tego samego przedmiotu nie powinno być możliwe;
- nie powinno być możliwe ponowne otrzymanie nagrody za ten sam prezent.

Warto również przetestować, czy istniejące reakcje prezentowe nie są wywoływane dwukrotnie przez różne reguły `Instead of giving`.

### Rozmieszczenie przedmiotów

Aktualny układ jest logiczny:

- Silver Amulet – Shrine;
- Green Sea Glass – Tidepools;
- Brass Dividers – Lighthouse;
- Worn Songbook – Ruins.

Szczególnie dobra jest zmiana lokalizacji amuletu: nie leży już na plaży, którą Mira regularnie odwiedza.

## 4. Umiejętności i nauka

<badge color="warning">Wymaga przygotowania pod drugie przejście</badge>

Obecny system umiejętności jest rozbudowany:

| Umiejętność | Postać ucząca |
|---|---|
| Cartography | Mira |
| Glyph Reading | Mira |
| Ancient Language | Mira |
| Music | Kael |

Poziomy od 0 do 3, postęp przez wykonywanie czynności i odblokowywanie kolejnych elementów świata tworzą sensowną strukturę.

Problem pojawia się w drugim przejściu.

Jeżeli gracz zachowuje poziomy, NPC powinni zauważyć jego umiejętności, ale nie mogą od razu zachowywać się tak, jakby pamiętali wcześniejsze lekcje.

To dwie odrębne rzeczy:

- **Bohater zna umiejętność.**
- **NPC nie pamięta, że wcześniej go jej nauczył.**

Dlatego należy dodać osobne dialogi reagujące na poziom umiejętności gracza. Nie należy ponownie uruchamiać nauki, jeżeli bohater ma już maksymalny poziom.

### Potencjalny problem logiczny

Masz kilka zmiennych postępu:

- `Rooms-charted`
- `Glyphs-read`
- `Translations-done`

Muszą one przetrwać restart razem z odpowiednimi poziomami umiejętności.

W przeciwnym razie można uzyskać niespójny stan: gracz ma poziom 3, ale gra uważa, że nie wykonał wcześniejszych czynności.

Należy zachować spójność między poziomem a postępem.

## 5. Zagadki, eksploracja i przedmioty

### Lokacje

Aktualna mapa zawiera:

- Beach
- Cave
- Shrine
- Cliff
- Cove
- Tidepools
- Spring
- Wreck
- Lighthouse
- Grove
- Ruins
- Vault

Układ jest wystarczający do obecnego etapu gry.

### Elementy, które warto sprawdzić

**A. Odkrywanie Cove**

Masz dwie drogi prowadzące do odkrycia Cove:
- logbook;
- odczytanie napisów w Cave Wall po zbadaniu Stone Tablet.

To dobre rozwiązanie, bo gracz może odkryć lokację na różne sposoby.

Należy sprawdzić, czy oba sposoby poprawnie ustawiają `Cove-found` i czy nie powodują podwójnego komunikatu.

**B. Lighthouse**

Droga do Lighthouse wymaga klucza z Wreck. Należy sprawdzić:
- czy klucz można zabrać;
- czy drzwi pozostają otwarte po odblokowaniu;
- czy nie można wejść do Lighthouse bez klucza;
- czy Brass Dividers pozostają dostępne po otwarciu drzwi.

**C. Ruins i Vault**

Otwieranie kamiennych drzwi wymaga znajomości języka starożytnego i odpowiedniej frazy.

To logiczne powiązanie umiejętności z eksploracją. Warto jednak sprawdzić, czy gracz nie może ominąć warunku przez wpisanie frazy przed zdobyciem odpowiedniej wiedzy.

**D. Instrumenty**

Clay Ocarina, Reed Pipe i Silver Flute pełnią funkcję instrumentów używanych w zagadce Songbird.

Usunięcie nagrody Brass Dividers za rozwiązanie zagadki jest zgodne z nowym układem przedmiotów.

Nie należy usuwać samej zagadki ani reakcji Songbird.

## 6. Dialogi i postęp rozmów

Obecny system opiera się na:
- `talk stage`;
- `progress`;
- `last stage`;
- `familiar`;
- `nickname`;
- `affectionate nickname`.

To pozwala na stopniowe odkrywanie postaci.

Największe ryzyko w drugim przejściu dotyczy resetowania rozmów.

Nie wystarczy wyzerować `progress`. Trzeba też sprawdzić:
- `talk stage`;
- `last stage`;
- `familiar`;
- statusy ostrzeżeń;
- zapamiętane przezwiska;
- status romansu.

W przeciwnym razie NPC mogą wyświetlać dialogi z późniejszych etapów, mimo że nie pamiętają bohatera.

### Szczególnie ważne

Nie należy resetować wszystkich zmiennych postaci bez rozróżnienia.

Przykładowo:

| Zmienna | Reset? |
|---|---|
| Affection | Tak |
| Attitude | Tak |
| Romanced | Tak |
| Familiar | Tak |
| Talk stage | Tak |
| Progress | Tak |
| Nickname | Tak |
| Favorite gift | Nie |
| Otrzymane przedmioty | Nie |
| Odblokowane wspomnienia | Nie |

Ostatnie trzy pozycje są częścią trwałego stanu świata.

## 7. Najważniejsza luka fabularna: prawdziwe zakończenie

<badge color="danger">Jeszcze niezaimplementowane</badge>

W obecnym kodzie nie ma jeszcze:
- ostatniej lokacji;
- grobu;
- inskrypcji z imieniem ojca;
- fragmentów fotografii;
- pełnej fotografii;
- ujawnienia wspólnego ojca;
- prawdziwego zakończenia.

To nie są drobne dodatki. Stanowią osobny finałowy ciąg fabularny, dlatego powinny mieć własną logikę warunków.

### Warunki prawdziwego zakończenia

Zgodnie z dotychczasowymi ustaleniami:

1. Pierwsze przejście musi zakończyć się samotnym odejściem.
2. Drugie przejście musi zostać rozpoczęte.
3. Gracz musi zbudować więź z obojgiem.
4. Może romansować maksymalnie z jedną osobą.
5. Musi dotrzeć do ostatniej lokacji.
6. Musi odnaleźć grób.
7. Musi zbadać grób i przeczytać inskrypcję.
8. Musi zebrać wszystkie fragmenty fotografii.
9. Musi połączyć je w pełną fotografię.
10. Dopiero wtedy może poznać prawdę o wspólnym ojcu Miry i Kaela.

Przyjaźń z obojgiem albo romans z jednym i przyjaźń z drugim powinny być równorzędnymi drogami do finału.

Nie wolno dopuścić do prawdziwego zakończenia, jeżeli gracz romansował z obojgiem.

### Ochrona twistu

To najważniejsze ograniczenie narracyjne.

Nie należy zmieniać istniejących dialogów Kaela:

- o ojcu i kompasie;
- o rybaku;
- o piosence napisanej przez ojca.

Nie należy również dodawać w scenach prezentów wskazówek, które połączą rybaka z latarnikiem.

Do momentu odnalezienia grobu i pełnej fotografii:
- Mira nie powinna rozpoznawać Kaela jako członka rodziny;
- Kael nie powinien rozpoznawać Miry jako członka rodziny;
- bohater nie powinien otrzymywać jednoznacznego potwierdzenia wspólnego ojca.

**Nie rozstrzygamy też, czy Mira i Kael mają tę samą matkę.** Finał powinien ujawniać wyłącznie potwierdzone fakty.

## 8. Potencjalne problemy techniczne Inform 7

Poniższe punkty wymagają szczególnej uwagi przy kompilacji i testowaniu.

| Element | Ryzyko | Priorytet |
|---|---|---|
| `When play begins` | Ponowne ustawianie zmiennych przy drugim przejściu | Krytyczny |
| `raise affection` | Wielokrotne przekraczanie progów | Wysoki |
| `update familiarity` | Niepożądana zmiana statusu postaci | Wysoki |
| `Instead of giving` | Nakładanie się reguł prezentowych | Wysoki |
| `Report examining` | Konflikt z `Carry out examining` | Średni |
| `Last carry out picking rule` | Nieprawidłowe zamykanie menu Songbird | Średni |
| `dividers-delivered` | Pozostałość po usuniętej nagrodzie | Niski |
| Testy zakończeń | Nie obejmują jeszcze drugiego przejścia | Krytyczny |

### `dividers-delivered`

Zmienna została pozostawiona po usunięciu nagrody Songbird.

Jeżeli nigdzie indziej nie jest używana, można ją usunąć. Przed usunięciem należy jednak sprawdzić wszystkie wystąpienia w kodzie i testach.

Nie jest to błąd, który sam w sobie blokuje grę.

### `Report examining` i `Carry out examining`

W Inform 7 reguły dotyczące tej samej czynności mogą wykonywać się w różnych etapach.

Jeżeli jedna reguła ustawia flagę, a druga wyświetla opis lub uruchamia tłumaczenie, trzeba sprawdzić, czy nie dochodzi do:
- podwójnego ustawiania stanu;
- powtarzania tekstu;
- wykonywania tłumaczenia przed spełnieniem warunków;
- blokowania standardowego opisu obiektu.

Nie oznacza to automatycznie, że obecne reguły są błędne. To miejsce wymagające testu w kompilowanej wersji.

### Songbird i `picking`

Menu Songbird ma własną obsługę wyboru melodii. Dodatkowa reguła `Last carry out picking rule` zamyka menu.

To konstrukcja, którą warto zachować, ale przetestować:
- prawidłowy wybór;
- błędny wybór;
- ponowną próbę;
- wyjście z menu;
- próbę wybrania melodii poza kontekstem Songbird.

## 9. Audyt testów

Obecne testy są dobrym początkiem:

- `mira-route`
- `kael-route`
- `triangle`
- `alone`
- `lore-alone`
- `logbook-route`
- `hidden-cove`
- `no-return`
- `gated`
- `too-soon`
- `bad-choices`
- `nickname`
- `ruins-route`
- `lesson-locked`
- `hidden-things`
- `memories`
- `memory-amulet`
- `memory-shard`
- `memory-dividers`
- `memory-songbook`

Jednak po rozbudowie potrzebny będzie osobny zestaw testów dla drugiego przejścia.

### Testy do dodania

| Test | Co sprawdza |
|---|---|
| `newgame-plus-unlock` | Czy samotne odejście odblokowuje drugie przejście |
| `newgame-plus-reset` | Czy relacje i pamięć NPC są resetowane |
| `newgame-plus-items` | Czy gracz i NPC zachowują przedmioty |
| `newgame-plus-skills` | Czy umiejętności i postęp pozostają zachowane |
| `newgame-plus-memories` | Czy cztery wspomnienia pozostają odblokowane |
| `newgame-plus-dialogue` | Czy NPC nie pamiętają bohatera |
| `newgame-plus-gifts` | Czy nie można ponownie otrzymać tych samych nagród |
| `final-friendship` | Czy przyjaźń z obojgiem pozwala na finał |
| `final-mira-romance` | Czy romans z Mirą i przyjaźń z Kaelem pozwalają na finał |
| `final-kael-romance` | Czy romans z Kaelem i przyjaźń z Mirą pozwalają na finał |
| `final-double-romance` | Czy romans z obojgiem blokuje finał |
| `final-no-grave` | Czy brak grobu blokuje finał |
| `final-no-photo` | Czy brak fotografii blokuje finał |
| `final-incomplete-photo` | Czy niepełna fotografia blokuje finał |
| `final-complete` | Czy wszystkie warunki uruchamiają zakończenie |

---

## 10. Zalecana kolejność prac

Nie dodawałbym wszystkiego naraz. Najbezpieczniej podzielić prace na etapy.

<box border radius="lg" gap={3} padding={3}>
  <row align="center" justify="between">
    **Etap 1 – stabilizacja obecnego kodu**
    <badge color="success">Najpierw</badge>
  </row>
  - Sprawdzenie wszystkich reguł inicjalizacyjnych.
  - Kontrola relacji i progów zażyłości.
  - Kontrola prezentów i wspomnień.
  - Sprawdzenie wszystkich istniejących testów.
  <divider color="subtle"/>
  **Etap 2 – architektura drugiego przejścia**
  - Oddzielenie stanu trwałego od resetowanego.
  - Zapisanie informacji o samotnym odejściu.
  - Przygotowanie bezpiecznego przejścia do nowej rozgrywki.
  <divider color="subtle"/>
  **Etap 3 – dialogi New Game+**
  - Reakcje na zachowane umiejętności.
  - Reakcje na przedmioty noszone przez NPC.
  - Próby udowodnienia wcześniejszej znajomości.
  - Nowe reakcje Miry i Kaela bez zdradzania twistu.
  <divider color="subtle"/>
  **Etap 4 – ostatnia lokacja i tajemnica**
  - Grób i inskrypcja.
  - Fragmenty fotografii.
  - Połączenie fotografii.
  - Ujawnienie wspólnego ojca.
  <divider color="subtle"/>
  **Etap 5 – prawdziwe zakończenie**
  - Warunki relacji.
  - Warunki fabularne.
  - Wspólne odejście bohaterów.
  - Testy wszystkich wariantów.
</box>

## 11. Ocena końcowa

| Obszar | Ocena |
|---|---|
| Podstawowa struktura gry | Dobra |
| System relacji | Dobry, wymaga testów progów |
| Dialogi i rozwój postaci | Dobra podstawa |
| Prezenty i wspomnienia | Dobrze zaprojektowane |
| Eksploracja | Dobra podstawa |
| System umiejętności | Dobry, wymaga przygotowania pod NG+ |
| Zakończenia obecnej gry | Częściowo kompletne |
| Drugie przejście | Niezaimplementowane |
| Ostateczna tajemnica | Niezaimplementowana |
| Testy | Dobre dla obecnej wersji, niewystarczające dla NG+ |

**Moja główna rekomendacja:** zacząć od etapu 1 i 2. Nie dodawać jeszcze grobu, fotografii ani dialogów finałowych. Najpierw musimy mieć pewność, że drugie przejście nie uszkodzi stanu świata i nie zmieni istniejących mechanik.

Jedno zastrzeżenie techniczne: to audyt statyczny oparty na przesłanej wersji i opisanych regułach. Nie mam tutaj wyniku kompilacji Inform 7, dlatego nie będę przedstawiał potencjalnych konfliktów reguł jako potwierdzonych błędów kompilatora.

**Następny krok:** przygotuję konkretne poprawki do obecnego kodu, zaczynając od pierwszego etapu — bez przebudowy dialogów i bez naruszania istniejącego twistu. <MemoryCite />
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"view_state":{},"code_blocks":{"0":{"id":"poc54e","edited":false,"previewable":false,"preview_language":null}},"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null}],"resolved_model_slug":"gpt-6-mini","conversation_context_citation_metadata":[{"citation_uuid":"6c8faaa8-c9de-41dd-9cf6-64ef80373bdd","feedback":null,"deleted":false,"retrieval_origin":"pca","citation":{"matched_text":"","start_idx":0,"end_idx":0,"alt":"","refs":[],"prompt_text":null,"title":"Audyt kodu Inform 7 (2)","url":"https://chatgpt.com/c/6b209874-4be8-83eb-8043-9281dc231691","pub_date":1797290468.327931,"snippet":"\"The Lost Island\" by Your Name\n\n[ =====================================================\n  PART A - GENERIC RULES (work for ANY person)\n  PART B - CONTENT (world and per-character texts)\n  PART C - DEBUG AND TESTS\n\n  HOW RELATIONSHIPS WORK\n  - Each character has six dialogue tiers. A tier opens only when its\n    condition is met (see \"tier is open for\" in Part A).\n  - Affection goes from 0 to 10. When one character passes 6 and then 8,\n    the other character loses 1 point each time (rivalry).\n  - Confession needs affection 8. The rival then becomes indifferent\n    (affection below 6) or hostile (affection 6 or more).\n  - If BOTH characters reach 10 before any confession, the love triangle\n    collapses: both turn hostile, no romance and no final tier are possible,\n    and the only ending left is the lonely one.\n  ===================================================== ]\n\nPart A - Generic rules\n\nSection 1 - Relationship data\n\nAttitude is a kind of value. The attitudes are friendly, indifferent and hostile.\n\nA person has an attitude.\nA person can be romanced or unromanced. A person is usually unromanced.\nA person can be familiar or unfamiliar. A person is usually unfamiliar.\nA person can be warned or unwarned. A person is usually unwarned.\nA person can be fulfilled or unfulfilled. A person is usually unfulfilled.\nA person has a number called affection.\nA person has a number called talk stage.\nA person has a number called progress.\nA person has a number called last stage.\nA person has a number called drain level.\nA person has a thing called favorite gift.\nA person has some text called nickname.\nA person has some text called affectionate nickname.\n\nThe talk partner is a person that varies. The talk partner is Mira.\n\nTablet-read is a truth state that varies. Tablet-read is false.\nLogbook-read is a truth state that varies. Logbook-read is false.\nCove-found is a truth state that varies. Cove-found is false.\nCompass-found is a truth state that varies. Compass-found is false.\nPage-found is a truth state that varies. Page-found is false.\nTriangle-collapse is a truth state that varies. Triangle-collapse is false.\nFinal-warning-given is a truth state that varies. Final-warning-given is false.\n\nCartography-level is a number that varies. Cartography-level is 0.\nGlyph-level is a number that varies. Glyph-level is 0.\nAncient-level is a number that varies. Ancient-level is 0.\nMusic-level is a number that varies. Music-level is 0.\nRooms-charted is a number that varies. Rooms-charted is 0.\nGlyphs-read is a number that varies. Glyphs-read is 0.\nTranslations-done is a number that varies. Translations-done is 0.\n\nManuscript-found is a truth state that varies. Manuscript-found is false.\nManuscript-shown is a truth state that varies. Manuscript-shown is false.\nAncient-phrase-known is a truth state that varies. Ancient-phrase-known is false.\nRuins-door-revealed is a truth state that varies. Ruins-door-revealed is false.\nVault-open is a truth state that varies. Vault-open is false.\nTune-menu-open is a truth state that varies. Tune-menu-open is false.\nDividers-delivered is a truth state that varies. Dividers-delivered is false.\nDividers-returned is a truth state that varies. Dividers-returned is false.\nSongbook-returned is a truth state that varies. Songbook-returned is false.\nTablet-translated is a truth state that varies. Tablet-translated is false.\nWall-translated is a truth state that varies. Wall-translated is false.\nLogbook-translated is a truth state that varies. Logbook-translated is false.\nManuscript-translated is a truth state that varies. Manuscript-translated is false.\n\nAn instrument is a kind of thing.\nA thing has a number called difficulty.\nA thing has a number called correct tune.\nThe tune instrument is a thing that varies.\n\nA room can be charted or uncharted. A room is usually uncharted.\nA room can be carved or bare. A room is usually bare.\nA room can be deciphered or undeciphered. A room is usually undeciphered.\n\nTo decide which person is the rival of (P - a person):\n\tif P is Mira:\n\t\tdecide on Kael;\n\totherwise:\n\t\tdecide on Mira.\n\nTo reveal the hidden path:\n\tnow cove-found is true.\n\nSection 2 - Affection, rivalry and the love triangle\n\nTo raise affection of (P - a person) by (N - a number):\n\tlet R be the rival of P;\n\tincrease the affection of P by N;\n\tif the affection of P is greater than 10:\n\t\tnow the affection of P is 10;\n\tif P is unromanced:\n\t\tif the affection of P is at least 6 and the drain level of P is less than 1:\n\t\t\tnow the drain level of P is 1;\n\t\t\tdrain R because of P;\n\t\tif the affection of P is at least 8 and the drain level of P is less than 2:\n\t\t\tnow the drain level of P is 2;\n\t\t\tdrain R because of P;\n\tsettle the love triangle.\n\nTo drain (R - a person) because of (P - a person):\n\tif R is unromanced and the affection of R is greater than 0:\n\t\tdecrease the affection of R by 1;\n\t\tif R is unwarned:\n\t\t\tnow R is warned;\n\t\t\tsay \"[paragraph break][R] glances your way and says nothing. Something between you has cooled a little.\"\n\nTo settle the love triangle:\n\tif triangle-collapse is false and Mira is unromanced and Kael is unromanced:\n\t\tif the affection of Mira is at least 10 and the affection of Kael is at least 10:\n\t\t\tnow triangle-collapse is true;\n\t\t\tnow the attitude of Mira is hostile;\n\t\t\tnow the attitude of Kael is hostile;\n\t\t\tsay \"[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.\";\n\t\totherwise:\n\t\t\tlet H be the affection of Mira;\n\t\t\tif the affection of Kael is greater than H:\n\t\t\t\tnow H is the affection of Kael;\n\t\t\tif H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:\n\t\t\t\tnow final-warning-given is true;\n\t\t\t\tsay \"[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time.\"\n\nTo update familiarity of (P - a person):\n\tif P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:\n\t\tnow P is familiar;\n\t\tsay \"[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]\".\n\nTo say address of (P - a person):\n\tif P is familiar:\n\t\tsay \"[affectionate nickname of P]\";\n\totherwise:\n\t\tsay \"[nickname of P]\".\n\nSection 3 - Dialogue tiers and their unlock conditions\n\nTo decide whether tier (N - a number) is open for (P - a person):\n\tif the attitude of P is not friendly:\n\t\tdecide no;\n\tif N is greater than the last stage of P:\n\t\tdecide no;\n\tif P is Mira:\n\t\tif N is 3 and tablet-read is false:\n\t\t\tdecide no;\n\t\tif N is 4 and page-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Kael is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Mira is unromanced:\n\t\t\tdecide no;\n\totherwise:\n\t\tif N is 4 and compass-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Mira is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Kael is unromanced:\n\t\t\tdecide no;\n\tdecide yes.\n\nSection 4 - Talking (numbered choices, chained menus)\n\nChatting is an action applying to one thing.\nUnderstand \"talk to [someone]\" as chatting.\nUnderstand \"chat with [someone]\" as chatting.\nUnderstand \"speak to [someone]\" as chatting.\n\nPicking is an action applying to one number.\nUnderstand \"[number]\" as picking.\n\nCheck chatting when the noun is yourself:\n\tsay \"You mutter something to yourself. It does not help.\" instead.\n\nCheck chatting when the talk stage of the talk partner is not 0:\n\tsay \"[The talk partner] is waiting for your answer. Type the number of your choice.\" instead.\n\n[ A talk starts at the next unfinished tier if it is open. ]\nCarry out chatting:\n\tnow the talk partner is the noun;\n\tlet T be the progress of the noun plus 1;\n\tif tier T is open for the noun:\n\t\tnow the talk stage of the noun is T;\n\totherwise:\n\t\tnow the talk stage of the noun is 0.\n\nReport chatting:\n\tif the talk stage of the noun is not 0:\n\t\tshow the menu for the noun;\n\totherwise:\n\t\tshow the idle line for the noun.\n\nBefore going when the talk stage of the talk partner is not 0:\n\tsay \"You can't just walk away mid-conversation. Type the number of your choice.\" instead.\n\nCheck picking when the talk stage of the talk partner is 0 and tune-menu-open is false:\n\tsay \"There is nothing to choose right now.\" instead.\n\nCheck picking when the number understood is less than 1 or the number understood is greater than 3:\n\tsay \"Choose 1, 2 or 3.\" instead.\n\n[ Runs after the reaction text from part B. It records the finished tier and moves on\n  to the next one if its condition is met, otherwise it ends the conversation. ]\nTo finish the dialogue step:\n\tnow the progress of the talk partner is the talk stage of the talk partner;\n\tupdate familiarity of the talk partner;\n\tlet T be the progress of the talk partner plus 1;\n\tif tier T is open for the talk partner:\n\t\tnow the talk stage of the talk partner is T;\n\t\tsay \"[paragraph break]\";\n\t\tshow the menu for the talk partner;\n\totherwise:\n\t\tnow the talk stage of the talk partner is 0;\n\t\tsay \"[paragraph break]\";\n\t\tshow the farewell for the talk partner.\n\nLast carry out picking rule:\n\tif tune-menu-open is true:\n\t\tnow tune-menu-open is false;\n\totherwise:\n\t\tfinish the dialogue step.\n\nSection 5 - Gifts\n\nInstead of giving something to someone when the attitude of the second noun is not friendly:\n\tsay \"[The second noun] does not seem interested in anything you have to offer.\" instead.\n\nInstead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:\n\tmove the noun to the second noun;\n\traise affection of the second noun by 2;\n\tshow the gift reaction for the second noun;\n\tupdate familiarity of the second noun.\n\nSection 6 - Confession (the point of no return)\n\nConfessing is an action applying to one thing.\nUnderstand \"confess to [someone]\" as confessing.\nUnderstand \"confess my love to [someone]\" as confessing.\n\nCheck confessing when the noun is yourself:\n\tsay \"That would be a very short conversation.\" instead.\n\nCheck confessing when the noun is romanced:\n\tsay \"You have already told [the noun] how you feel.\" instead.\n\nCheck confessing when the attitude of the noun is not friendly:\n\tsay \"[The noun] will not even look at you.\" instead.\n\nCheck confessing when the affection of the noun is less than 8:\n\tsay \"It is too soon. [The noun] would not understand.\" instead.\n\n[ The rival reacts: hostile if they were already close, indifferent otherwise. ]\nCarry out confessing:\n\tnow the noun is romanced;\n\tlet R be the rival of the noun;\n\tif the affection of R is at least 6:\n\t\tnow the attitude of R is hostile;\n\totherwise:\n\t\tnow the attitude of R is indifferent.\n\nSection 7 - Leaving the island (the player chooses when)\n\nDeparting is an action applying to nothing.\nUnderstand \"sail away\" or \"sail\" or \"row away\" or \"depart\" or \"leave the island\" as departing.\n\nCheck departing when the player is not in the Cove:\n\tsay \"You would need a boat for that. Perhaps there is one somewhere along the coast.\" instead.\n\nCheck departing when the talk stage of the talk partner is not 0:\n\tsay \"Finish the conversation first. Type the number of your choice.\" instead.\n\nCarry out departing:\n\tsay \"This is it. Once you sail, you will not come back. Leave the island for good? \";\n\tif the player consents:\n\t\tconclude the story;\n\totherwise:\n\t\tsay \"You step back from the boat. There is still time.\"\n\nTo conclude the story:\n\tif triangle-collapse is true:\n\t\tend the story saying \"At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.\";\n\totherwise if Mira is romanced:\n\t\tif Mira is fulfilled:\n\t\t\tend the story finally saying \"Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.\";\n\totherwise if Kael is romanced:\n\t\tif Kael is fulfilled:\n\t\t\tend the story finally saying \"Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Kael sail away at dawn, his music carrying across the water.\";\n\totherwise:\n\t\tif tablet-read is true or logbook-read is true:\n\t\t\tend the story saying \"You leave the island alone, carrying its warning. You will never forget it.\";\n\t\totherwise:\n\t\t\tend the story saying \"You leave the island alone, and forget it by morning.\"\n\nPart B - Content\n\nSection 8 - World\n\nThe Beach is a room. \"You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.\"\nThe Cave is north of the Beach. \"The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.\"\nThe Shrine is north of the Cave. \"Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls.\"\nThe Cliff is east of the Beach. \"Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut.\"\nThe Cove is below the Cliff. \"A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY.\"\nThe Tidepools are south of the Beach. \"Shallow pools glitter between black rocks. A narrow channel winds on to the south.\"\nThe Spring is south of the Tidepools. \"A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea.\"\nThe Wreck is west of the Beach. \"The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck.\"\nThe Lighthouse is a room. \"The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window.\"\n\nThe iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.\nThe brass key unlocks the iron door.\n\nInstead of going down when the player is in the Cliff and cove-found is false:\n\tsay \"The cliff drops away in sheer rock. You see no way down.\"\n\nThe silver amulet is in the Beach. \"A silver amulet glints between the pebbles.\"\nThe description of the silver amulet is \"A tarnished amulet engraved with the same symbols you saw in the cave.\"\n\nThe sea-glass shard is in the Tidepools. \"A shard of green sea-glass catches the light.\"\nThe description of the sea-glass shard is \"Smooth and green, worn round by the waves.\"\n\nThe weathered compass is in the Spring. \"A weathered compass lies half-buried in the sand beneath the water.\"\nThe description of the weathered compass is \"Scratched initials are worn into the brass back. The needle still swings toward the sea.\"\n\nCarry out taking the weathered compass:\n\tnow compass-found is true.\n\nThe rusted chest is a closed openable container in the Wreck. It is fixed in place.\nThe brass key is in the rusted chest.\nThe description of the brass key is \"A small brass key, green at the edges.\"\n\nThe writing desk is a supporter in the Lighthouse. It is fixed in place.\nThe torn journal page is on the writing desk. \"A torn journal page lies on the desk.\"\nThe description of the torn journal page is \"A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast.\"\n\nCarry out taking the torn journal page:\n\tnow page-found is true.\n\nThe logbook is on the writing desk. It is fixed in place.\nThe description of the logbook is \"The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'\"\n\nCarry out examining the logbook:\n\tnow logbook-read is true;\n\treveal the hidden path.\n\nThe stone tablet is in the Shrine. It is fixed in place.\nThe description of the stone tablet is \"You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret.\"\n\nCarry out examining the stone tablet:\n\tnow tablet-read is true.\n\nThe cave wall is in the Cave. It is scenery.\nUnderstand \"symbols\" or \"carvings\" or \"wall\" or \"walls\" as the cave wall.\n\nInstead of examining the cave wall:\n\tif tablet-read is true:\n\t\tif cove-found is false:\n\t\t\treveal the hidden path;\n\t\t\tsay \"With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.\";\n\t\totherwise:\n\t\t\tsay \"The spiral still points east, toward the cliff and the hidden path below it.\";\n\totherwise:\n\t\tsay \"Spirals and wavy lines wind across the stone. They mean nothing to you yet.\";\n\ttranslate the cave wall.\n\nThe wooden boat is in the Cove. It is scenery.\nThe description of the wooden boat is \"A small wooden boat, patched but sound. Its oars are neatly stowed.\"\n\nInstead of giving the weathered compass to Kael:\n\tsay \"Better to tell Kael where you found it first. Try talking to him.\"\n\nInstead of giving the torn journal page to Mira:\n\tsay \"Mira should hear where you found it first. Try talking to her.\"\n\nMira is a woman in the Cave.\nThe description of Mira is \"A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back.\"\n\nKael is a man in the Beach.\nThe description of Kael is \"A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax.\"\n\nWhen play begins:\n\tnow the favorite gift of Mira is the silver amulet;\n\tnow the favorite gift of Kael is the sea-glass shard;\n\tnow the last stage of Mira is 6;\n\tnow the last stage of Kael is 6;\n\tnow the nickname of Mira is \"stranger\";\n\tnow the affectionate nickname of Mira is \"wanderer\";\n\tnow the nickname of Kael is \"castaway\";\n\tnow the affectionate nickname of Kael is \"little tide\";\n\tsay \"You wake up on a beach with no memory of how you got here.[paragraph break]\".\n\nSection 9 - Menus (one phrase for all characters)\n\nTo show the menu for (P - a person):\n\tif P is Mira:\n\t\tif the talk stage of Mira is 1:\n\t\t\tsay \"Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.\";\n\t\totherwise if the talk stage of Mira is 2:\n\t\t\tsay \"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.\";\n\t\totherwise if the talk stage of Mira is 3:\n\t\t\tsay \"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.\";\n\t\totherwise if the talk stage of Mira is 4:\n\t\t\tsay \"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.\";\n\t\totherwise if the talk stage of Mira is 5:\n\t\t\tsay \"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.\";\n\t\totherwise if the talk stage of Mira is 6:\n\t\t\tsay \"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.\";\n\totherwise if P is Kael:\n\t\tif the talk stage of Kael is 1:\n\t\t\tsay \"Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.\";\n\t\totherwise if the talk stage of Kael is 2:\n\t\t\tsay \"Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.\";\n\t\totherwise if the talk stage of Kael is 3:\n\t\t\tsay \"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.\";\n\t\totherwise if the talk stage of Kael is 4:\n\t\t\tsay \"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.\";\n\t\totherwise if the talk stage of Kael is 5:\n\t\t\tsay \"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.\";\n\t\totherwise if the talk stage of Kael is 6:\n\t\t\tsay \"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time.\"\n\nSection 10 - Idle lines, farewells, hints and reactions to gifts\n\nTo show the idle line for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif Mira is fulfilled:\n\t\t\tsay \"Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'\";\n\t\totherwise:\n\t\t\tsay \"Mira smiles. 'I think we've said everything for now.'\";\n\t\t\tshow the waiting hint for Mira;\n\t\t\tif the affection of Mira is at least 8 and Mira is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)\";\n\t\tshow the teaching hint for Mira;\n\totherwise if P is Kael:\n\t\tif Kael is fulfilled:\n\t\t\tsay \"Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'\";\n\t\totherwise:\n\t\t\tsay \"Kael grins. 'Come find me when you have a new story, [address of Kael].'\";\n\t\t\tshow the waiting hint for Kael;\n\t\t\tif the affection of Kael is at least 8 and Kael is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)\";\n\t\tshow the teaching hint for Kael.\n\nTo show the cold shoulder for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira does not look up from the wall. 'We have nothing more to say to each other.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael turns his back and plays a harsh, broken chord.\"\n\nTo show the distant line for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.\";\n\totherwise if P is Kael:\n\t\tsay \"Kael nods without breaking his melody. 'Castaway,' he says, and nothing more.\"\n\nTo show the farewell for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif the affection of Mira is at least 4:\n\t\t\tsay \"Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.\";\n\t\totherwise:\n\t\t\tsay \"Mira turns back to the wall and does not look at you again.\";\n\t\tshow the waiting hint for Mira;\n\totherwise if P is Kael:\n\t\tsay \"Kael returns to his instrument, and a soft melody drifts across the beach.\";\n\t\tshow the waiting hint for Kael.\n\n[ Tells the player what a locked tier is waiting for. ]\nTo show the waiting hint for (P - a person):\n\tlet T be the progress of P plus 1;\n\tif P is Mira:\n\t\tif T is 3:\n\t\t\tsay \" 'I wonder what is written on that tablet in the shrine,' she murmurs.\";\n\t\totherwise if T is 4:\n\t\t\tsay \" 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'\";\n\totherwise if P is Kael:\n\t\tif T is 4:\n\t\t\tsay \" 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'\"\n\nTo show the gift reaction for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'\"\n\nTo show the rival reaction for (P - a person):\n\tlet R be the rival of P;\n\tif the attitude of R is hostile:\n\t\tsay \"[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.\";\n\totherwise:\n\t\tsay \"[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again.\"\n\nSection 11 - Mira's reactions\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 1:\n\tif the number understood is 1:\n\t\tsay \"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'\";\n\t\traise affection of Mira by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"She smiles, caught off guard. 'Nobody ever notices.'\";\n\t\traise affection of Mira by 2;\n\totherwise:\n\t\tsay \"She shrugs and turns back to the wall.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 2:\n\tif the number understood is 1:\n\t\tsay \"'Really?' She hands you a piece of charcoal. 'Start with the left column.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'I was a cartographer,' she says. 'I think. It is hard to remember.'\";\n\t\traise affection of Mira by 1;\n\totherwise:\n\t\tsay \"'Funny,' she says flatly.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 3:\n\tif the number understood is 1:\n\t\tsay \"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.\";\n\t\tdecrease the affection of Mira by 1;\n\totherwise:\n\t\tsay \"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'\";\n\t\traise affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 4:\n\tif the number understood is 1:\n\t\tsay \"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'\";\n\t\traise affection of Mira by 3;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.\";\n\t\traise affection of Mira by 2;\n\t\treveal the hidden path;\n\totherwise:\n\t\tsay \"Her face closes like a door. 'Then keep your secrets.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 5:\n\tif the number understood is 1:\n\t\tsay \"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'\";\n\t\traise affection of Mira by 3;\n\totherwise:\n\t\tsay \"'Of course,' she says coldly. 'It is none of my business.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 6:\n\tif the number understood is 1:\n\t\tsay \"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'\";\n\t\tnow Mira is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'\";\n\t\tnow Mira is fulfilled;\n\totherwise:\n\t\tsay \"She nods, though something dims behind her eyes. 'I understand. I will wait.'\"\n\nReport confessing when the noun is Mira:\n\tsay \"Mira takes your hand. 'I feel the same, [address of Mira],' she says.\";\n\tshow the rival reaction for Mira.\n\nSection 12 - Kael's reactions\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 1:\n\tif the number understood is 1:\n\t\tsay \"'Then we have something in common,' he says, and the grin softens.\";\n\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"He laughs, surprised and pleased. 'Most people just ask me to stop.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"He shrugs and strums something low and mournful.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 2:\n\tif the number understood is 1:\n\t\tsay \"He places your fingers on the strings. 'Slowly. Let the sound find you.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'It was my father's,' he says. 'It points to the sea when I am lost.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"His golden eyes narrow. 'Careful what you say on my beach.'\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 3:\n\tif the number understood is 1:\n\t\tsay \"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'\";\n\t\traise affection of Kael by 2;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Fair enough,' he says. 'The tide will wait.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"He nods slowly, hiding something behind the smile. 'Of course.'\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 4:\n\tif the number understood is 1:\n\t\tif the player carries the weathered compass:\n\t\t\tmove the weathered compass to Kael;\n\t\t\tsay \"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'\";\n\t\t\traise affection of Kael by 3;\n\t\totherwise:\n\t\t\tsay \"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'\";\n\t\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 5:\n\tif the number understood is 1:\n\t\tsay \"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.\";\n\t\traise affection of Kael by 3;\n\totherwise:\n\t\tsay \"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 6:\n\tif the number understood is 1:\n\t\tsay \"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.\";\n\t\tnow Kael is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.\";\n\t\tnow Kael is fulfilled;\n\totherwise:\n\t\tsay \"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.\"\n\nReport confessing when the noun is Kael:\n\tsay \"Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.\";\n\tshow the rival reaction for Kael.\n\nSection 13 - Lessons, skills and practice\n\n[ Skills are taught once affection reaches 6.\n  Mira teaches cartography, glyph reading and the ancient language.\n  Kael teaches music (clay ocarina, reed pipe, silver flute).\n  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]\n\nLearning is an action applying to one topic.\nUnderstand \"learn [text]\" as learning.\nUnderstand \"study [text]\" as learning.\n\nCarry out learning:\n\tif the player's command includes \"cartography\" or the player's command includes \"map\" or the player's command includes \"maps\":\n\t\trun the cartography lesson;\n\totherwise if the player's command includes \"glyph\" or the player's command includes \"glyphs\" or the player's command includes \"signs\":\n\t\trun the glyph lesson;\n\totherwise if the player's command includes \"ancient\" or the player's command includes \"language\" or the player's command includes \"tongue\":\n\t\trun the ancient lesson;\n\totherwise if the player's command includes \"music\" or the player's command includes \"ocarina\" or the player's command includes \"pipe\" or the player's command includes \"flute\" or the player's command includes \"instrument\":\n\t\trun the music lesson;\n\totherwise:\n\t\tsay \"You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you.\"\n\nTo run the cartography lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you cartography, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if cartography-level is 0:\n\t\tnow cartography-level is 1;\n\t\tsay \"Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'\";\n\totherwise if cartography-level is 1:\n\t\tif rooms-charted is less than 4:\n\t\t\tsay \"'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 2;\n\t\t\tsay \"Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'\";\n\totherwise if cartography-level is 2:\n\t\tif rooms-charted is less than 8:\n\t\t\tsay \"'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 3;\n\t\t\tsay \"Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about maps.\"\n\nTo run the glyph lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you to read the old signs, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if glyph-level is 0:\n\t\tnow glyph-level is 1;\n\t\tsay \"Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'\";\n\totherwise if glyph-level is 1:\n\t\tif glyphs-read is less than 2:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 2;\n\t\t\tsay \"Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'\";\n\totherwise if glyph-level is 2:\n\t\tif glyphs-read is less than 4:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 3;\n\t\t\tsay \"Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the signs.\"\n\nTo run the ancient lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you the ancient language, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if manuscript-shown is false:\n\t\tsay \"'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'\";\n\totherwise if ancient-level is 0:\n\t\tnow ancient-level is 1;\n\t\tsay \"'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'\";\n\totherwise if ancient-level is 1:\n\t\tif translations-done is less than 2:\n\t\t\tsay \"'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 2;\n\t\t\tsay \"Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'\";\n\totherwise if ancient-level is 2:\n\t\tif translations-done is less than 4:\n\t\t\tsay \"'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 3;\n\t\t\tsay \"'Perfect,' Mira breathes. 'You speak it as the keepers did.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the old tongue.\"\n\nTo run the music lesson:\n\tif Kael is not in the location:\n\t\tsay \"Only Kael can teach you to play, and he is not here.\";\n\totherwise if the attitude of Kael is not friendly:\n\t\tsay \"Kael will not teach you anything right now.\";\n\totherwise if the affection of Kael is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'\";\n\totherwise if music-level is 0:\n\t\tif the player carries the clay ocarina:\n\t\t\tnow music-level is 1;\n\t\t\tsay \"Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'\";\n\t\totherwise:\n\t\t\tsay \"'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'\";\n\totherwise if music-level is 1:\n\t\tif the player carries the reed pipe:\n\t\t\tnow music-level is 2;\n\t\t\tsay \"He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.\";\n\t\totherwise:\n\t\t\tsay \"'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'\";\n\totherwise if music-level is 2:\n\t\tif the player carries the silver flute:\n\t\t\tnow music-level is 3;\n\t\t\tsay \"Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.\";\n\t\totherwise:\n\t\t\tsay \"'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'\";\n\totherwise:\n\t\tsay \"'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'\"\n\nTo settle the ruins door:\n\tif cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:\n\t\tnow ruins-door-revealed is true;\n\t\tmove the stone door to the Ruins;\n\t\tsay \"[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look.\"\n\nTo show the teaching hint for (P - a person):\n\tif P is Mira and the affection of Mira is at least 6:\n\t\tif cartography-level is less than 3 or glyph-level is less than 3:\n\t\t\tsay \" 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)\";\n\t\tif manuscript-shown is true and ancient-level is less than 3:\n\t\t\tsay \" (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)\";\n\totherwise if P is Kael and the affection of Kael is at least 6:\n\t\tif music-level is less than 3:\n\t\t\tsay \" 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)\";\n\t\tif Kael carries the glass bottle and the affection of Kael is at least 7:\n\t\t\tsay \" His hand rests on the glass bottle at his belt, as if he were deciding something.\"\n\nChecking skills is an action out of world.\nUnderstand \"skills\" as checking skills.\n\nCarry out checking skills:\n\tsay \"Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done].\"\n\nSection 14 - Practising the skills\n\nCharting is an action applying to nothing.\nUnderstand \"draw map\" or \"chart\" or \"chart area\" or \"map area\" as charting.\n\nCheck charting when cartography-level is 0:\n\tsay \"You have no idea how to chart a place properly. Perhaps someone could teach you.\" instead.\n\nCheck charting when the location is charted:\n\tsay \"You have already charted this place.\" instead.\n\nCarry out charting:\n\tnow the location is charted;\n\tincrease rooms-charted by 1;\n\tsay \"You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)\";\n\tif the location is the Wreck and the reed pipe is off-stage:\n\t\tmove the reed pipe to the Wreck;\n\t\tsay \"[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth.\"\n\nDeciphering is an action applying to nothing.\nUnderstand \"read signs\" or \"read glyphs\" or \"read carvings\" or \"decipher\" or \"decipher signs\" as deciphering.\n\nCheck deciphering when glyph-level is 0:\n\tsay \"The carvings are only scratches to you. Perhaps someone could teach you to read them.\" instead.\n\nCheck deciphering when the location is bare:\n\tsay \"You see nothing carved here.\" instead.\n\nCheck deciphering when the location is deciphered:\n\tsay \"You have already read everything carved here.\" instead.\n\nCheck deciphering when the location is the Lighthouse and glyph-level is less than 2:\n\tsay \"The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill.\" instead.\n\nCarry out deciphering:\n\tnow the location is deciphered;\n\tincrease glyphs-read by 1;\n\tif the location is the Cave:\n\t\tsay \"The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Shrine:\n\t\tsay \"Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Wreck:\n\t\tsay \"Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Lighthouse:\n\t\tsay \"Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)\";\n\t\tif the silver flute is off-stage:\n\t\t\tmove the silver flute to the Lighthouse;\n\totherwise if the location is the Ruins:\n\t\tsay \"The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)\"\n\nPlaying is an action applying to one thing.\nUnderstand \"play [something]\" as playing.\n\nCheck playing when the noun is not an instrument:\n\tsay \"You cannot play that.\" instead.\n\nCheck playing when the player does not carry the noun:\n\tsay \"You need to be holding it first.\" instead.\n\nCheck playing when the difficulty of the noun is greater than music-level:\n\tsay \"You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet.\" instead.\n\nCarry out playing:\n\tif the player is in the Grove:\n\t\tnow tune-menu-open is true;\n\t\tnow the tune instrument is the noun.\n\nReport playing:\n\tif the player is in the Grove:\n\t\tsay \"You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.\";\n\totherwise:\n\t\tsay \"You play a few notes on [the noun]. The wind carries them away over the island.\"\n\nCarry out picking when tune-menu-open is true:\n\tif the number understood is the correct tune of the tune instrument:\n\t\tsay \"The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.\";\n\t\tif the tune instrument is the silver flute and dividers-delivered is false:\n\t\t\tnow dividers-delivered is true;\n\t\t\tmove the brass dividers to the Grove;\n\t\t\tsay \"[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.\";\n\totherwise:\n\t\tsay \"The songbird tilts its head and stays silent. Perhaps that was not the right tune.\"\n\nBefore going when tune-menu-open is true:\n\tnow tune-menu-open is false.\n\nSpeaking is an action applying to one topic.\nUnderstand \"say [text]\" as speaking.\nUnderstand \"speak [text]\" as speaking.\n\nCheck speaking when the player is not in the Ruins:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when ruins-door-revealed is false:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when vault-open is true:\n\tsay \"The stone door already stands open.\" instead.\n\nCheck speaking when the player's command does not include \"sael ruun varen\":\n\tsay \"Your words fade, unanswered.\" instead.\n\nCheck speaking when ancient-phrase-known is false:\n\tsay \"The words feel empty in your mouth, as if you were repeating a sound without understanding it.\" instead.\n\nCarry out speaking:\n\tnow vault-open is true.\n\nReport speaking:\n\tsay \"As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond.\"\n\nSection 15 - Expansion: new places and things\n\nThe Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.\n\nThe Grove is west of the Shrine. \"Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch.\"\nThe Ruins are east of the Shrine. \"Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine.\"\nThe Vault is east of the Ruins. \"A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient.\"\n\nBefore going east when the player is in the Ruins and vault-open is false:\n\tsay \"Only solid wall lies that way.\" instead.\n\nThe songbird is in the Grove. It is scenery.\nThe description of the songbird is \"A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune.\"\n\nThe stone door is a thing. It is scenery.\nThe description of the stone door is \"A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you.\"\n\nInstead of opening the stone door when vault-open is false:\n\tsay \"The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you.\"\n\nInstead of pushing the stone door when vault-open is false:\n\tsay \"You throw your weight against the stone door. It does not move at all.\"\n\nInstead of pulling the stone door when vault-open is false:\n\tsay \"There is nothing to grip. The stone door does not move.\"\n\nThe clay ocarina is an instrument in the Shrine. \"A clay ocarina rests on a flat stone.\"\nThe description of the clay ocarina is \"A palm-sized clay ocarina with four finger holes, glazed the color of the sea.\"\nThe difficulty of the clay ocarina is 1.\nThe correct tune of the clay ocarina is 2.\n\nThe reed pipe is an instrument.\nThe initial appearance of the reed pipe is \"A reed pipe lies wrapped in oilcloth beneath the keel.\"\nThe description of the reed pipe is \"A shepherd's reed pipe of seven hollow tubes, bound with waxed thread.\"\nThe difficulty of the reed pipe is 2.\nThe correct tune of the reed pipe is 3.\n\nThe silver flute is an instrument.\nThe initial appearance of the silver flute is \"A silver flute lies wrapped in cloth behind a loose stone.\"\nThe description of the silver flute is \"A slender silver flute, tarnished but sound. Delicate glyphs run along its length.\"\nThe difficulty of the silver flute is 3.\nThe correct tune of the silver flute is 1.\n\nThe brass dividers are a thing.\nThe initial appearance of the brass dividers is \"Something small and bright glints in the grass: a pair of brass dividers.\"\nThe description of the brass dividers is \"A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg.\"\n\nThe worn songbook is in the Vault. \"A worn songbook lies on a stone shelf.\"\nThe description of the worn songbook is \"A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line.\"\n\nThe glass bottle is a closed openable container. It is carried by Kael.\nThe description of the glass bottle is \"A small bottle of thick green glass, stoppered with wax.\"\nThe manuscript is in the glass bottle.\nThe description of the manuscript is \"A brittle sheet covered in dense, flowing script. It is clearly very old.\"\n\nCarry out taking the manuscript:\n\tnow manuscript-found is true.\n\nInstead of asking Kael for the glass bottle when Kael carries the glass bottle:\n\tif the attitude of Kael is not friendly:\n\t\tsay \"Kael will not even look at you.\";\n\totherwise if the affection of Kael is less than 7:\n\t\tsay \"Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'\";\n\totherwise:\n\t\tmove the glass bottle to the player;\n\t\tsay \"Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands.\"\n\nInstead of showing the manuscript to Mira when the player carries the manuscript:\n\tif the attitude of Mira is not friendly:\n\t\tsay \"Mira will not even look at it.\";\n\totherwise if manuscript-shown is true:\n\t\tsay \"Mira has already studied the manuscript.\";\n\totherwise:\n\t\tnow manuscript-shown is true;\n\t\tsay \"Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'\"\n\nReport examining the manuscript when ancient-level is 0:\n\tsay \"You cannot read a word of it. Perhaps Mira would recognize the script.\"\n\nReport examining the manuscript when ancient-level is at least 1:\n\tif manuscript-translated is false:\n\t\tnow manuscript-translated is true;\n\t\tincrease translations-done by 1;\n\tnow ancient-phrase-known is true;\n\tsay \"The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory.\"\n\nReport examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:\n\tnow tablet-translated is true;\n\tincrease translations-done by 1;\n\tsay \"With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'\"\n\nReport examining the logbook when ancient-level is at least 1 and logbook-translated is false:\n\tnow logbook-translated is true;\n\tincrease translations-done by 1;\n\tsay \"Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten.\"\n\nTo translate the cave wall:\n\tif ancient-level is at least 1 and wall-translated is false:\n\t\tnow wall-translated is true;\n\t\tincrease translations-done by 1;\n\t\tsay \"[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'\"\n\nInstead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:\n\tmove the brass dividers to Mira;\n\tnow dividers-returned is true;\n\traise affection of Mira by 3;\n\tsay \"Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'\";\n\tupdate familiarity of Mira.\n\nInstead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:\n\tmove the worn songbook to Kael;\n\tnow songbook-returned is true;\n\traise affection of Kael by 3;\n\tsay \"Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'\";\n\tupdate familiarity of Kael.\n\nPart C - Debug and tests (remove before release)\n\nChecking mood is an action out of world.\nUnderstand \"mood\" as checking mood.\n\nCarry out checking mood:\n\tsay \"Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if].\"\n\nTest mira-route with \"north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes\".\nTest kael-route with \"south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes\".\nTest triangle with \"take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes\".\nTest alone with \"talk to kael / 3 / 3 / 1 / east / down / sail away / yes\".\nTest lore-alone with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / yes\".\nTest logbook-route with \"west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes\".\nTest hidden-cove with \"east / down / sail away / mood\".\nTest no-return with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west\".\nTest gated with \"north / talk to mira / 2 / 1 / talk to mira / mood\".\nTest too-soon with \"north / talk to mira / 2 / confess to mira / mood\".\nTest bad-choices with \"north / talk to mira / 3 / 3 / mood\".\nTest nickname with \"north / talk to mira / 2 / 1 / mood\".\nTest ruins-route with \"south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes\".\nTest lesson-locked with \"north / talk to mira / 2 / 1 / learn cartography / skills\".\nTest hidden-things with \"learn cartography / draw map / play ocarina / say sael ruun varen\".","attribution":"Past chat","category":"memory","retrieval_origin":"pca","type":"grouped_webpages"}},{"citation_uuid":"e4c4adcf-fc94-487d-82af-8ab052c9ba7d","feedback":null,"deleted":false,"retrieval_origin":"pca","citation":{"matched_text":"","start_idx":0,"end_idx":0,"alt":"","refs":[],"prompt_text":null,"title":"Audyt kodu Inform 7 (1)","url":"https://chatgpt.com/c/6b207fb6-bec0-83eb-9bae-2ff20efdda3a","pub_date":1797290468.327931,"snippet":"\"The Lost Island\" by Your Name\n\n[ =====================================================\n  PART A - GENERIC RULES (work for ANY person)\n  PART B - CONTENT (world and per-character texts)\n  PART C - DEBUG AND TESTS\n\n  HOW RELATIONSHIPS WORK\n  - Each character has six dialogue tiers. A tier opens only when its\n    condition is met (see \"tier is open for\" in Part A).\n  - Affection goes from 0 to 10. When one character passes 6 and then 8,\n    the other character loses 1 point each time (rivalry).\n  - Confession needs affection 8. The rival then becomes indifferent\n    (affection below 6) or hostile (affection 6 or more).\n  - If BOTH characters reach 10 before any confession, the love triangle\n    collapses: both turn hostile, no romance and no final tier are possible,\n    and the only ending left is the lonely one.\n  ===================================================== ]\n\nPart A - Generic rules\n\nSection 1 - Relationship data\n\nAttitude is a kind of value. The attitudes are friendly, indifferent and hostile.\n\nA person has an attitude.\nA person can be romanced or unromanced. A person is usually unromanced.\nA person can be familiar or unfamiliar. A person is usually unfamiliar.\nA person can be warned or unwarned. A person is usually unwarned.\nA person can be fulfilled or unfulfilled. A person is usually unfulfilled.\nA person has a number called affection.\nA person has a number called talk stage.\nA person has a number called progress.\nA person has a number called last stage.\nA person has a number called drain level.\nA person has a thing called favorite gift.\nA person has some text called nickname.\nA person has some text called affectionate nickname.\n\nThe talk partner is a person that varies. The talk partner is Mira.\n\nTablet-read is a truth state that varies. Tablet-read is false.\nLogbook-read is a truth state that varies. Logbook-read is false.\nCove-found is a truth state that varies. Cove-found is false.\nCompass-found is a truth state that varies. Compass-found is false.\nPage-found is a truth state that varies. Page-found is false.\nTriangle-collapse is a truth state that varies. Triangle-collapse is false.\nFinal-warning-given is a truth state that varies. Final-warning-given is false.\n\nCartography-level is a number that varies. Cartography-level is 0.\nGlyph-level is a number that varies. Glyph-level is 0.\nAncient-level is a number that varies. Ancient-level is 0.\nMusic-level is a number that varies. Music-level is 0.\nRooms-charted is a number that varies. Rooms-charted is 0.\nGlyphs-read is a number that varies. Glyphs-read is 0.\nTranslations-done is a number that varies. Translations-done is 0.\n\nManuscript-found is a truth state that varies. Manuscript-found is false.\nManuscript-shown is a truth state that varies. Manuscript-shown is false.\nAncient-phrase-known is a truth state that varies. Ancient-phrase-known is false.\nRuins-door-revealed is a truth state that varies. Ruins-door-revealed is false.\nVault-open is a truth state that varies. Vault-open is false.\nTune-menu-open is a truth state that varies. Tune-menu-open is false.\nDividers-delivered is a truth state that varies. Dividers-delivered is false.\nDividers-returned is a truth state that varies. Dividers-returned is false.\nSongbook-returned is a truth state that varies. Songbook-returned is false.\nTablet-translated is a truth state that varies. Tablet-translated is false.\nWall-translated is a truth state that varies. Wall-translated is false.\nLogbook-translated is a truth state that varies. Logbook-translated is false.\nManuscript-translated is a truth state that varies. Manuscript-translated is false.\n\nAn instrument is a kind of thing.\nA thing has a number called difficulty.\nA thing has a number called correct tune.\nThe tune instrument is a thing that varies.\n\nA room can be charted or uncharted. A room is usually uncharted.\nA room can be carved or bare. A room is usually bare.\nA room can be deciphered or undeciphered. A room is usually undeciphered.\n\nTo decide which person is the rival of (P - a person):\n\tif P is Mira:\n\t\tdecide on Kael;\n\totherwise:\n\t\tdecide on Mira.\n\nTo reveal the hidden path:\n\tnow cove-found is true.\n\nSection 2 - Affection, rivalry and the love triangle\n\nTo raise affection of (P - a person) by (N - a number):\n\tlet R be the rival of P;\n\tincrease the affection of P by N;\n\tif the affection of P is greater than 10:\n\t\tnow the affection of P is 10;\n\tif P is unromanced:\n\t\tif the affection of P is at least 6 and the drain level of P is less than 1:\n\t\t\tnow the drain level of P is 1;\n\t\t\tdrain R because of P;\n\t\tif the affection of P is at least 8 and the drain level of P is less than 2:\n\t\t\tnow the drain level of P is 2;\n\t\t\tdrain R because of P;\n\tsettle the love triangle.\n\nTo drain (R - a person) because of (P - a person):\n\tif R is unromanced and the affection of R is greater than 0:\n\t\tdecrease the affection of R by 1;\n\t\tif R is unwarned:\n\t\t\tnow R is warned;\n\t\t\tsay \"[paragraph break][R] glances your way and says nothing. Something between you has cooled a little.\"\n\nTo settle the love triangle:\n\tif triangle-collapse is false and Mira is unromanced and Kael is unromanced:\n\t\tif the affection of Mira is at least 10 and the affection of Kael is at least 10:\n\t\t\tnow triangle-collapse is true;\n\t\t\tnow the attitude of Mira is hostile;\n\t\t\tnow the attitude of Kael is hostile;\n\t\t\tsay \"[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.\";\n\t\totherwise:\n\t\t\tlet H be the affection of Mira;\n\t\t\tif the affection of Kael is greater than H:\n\t\t\t\tnow H is the affection of Kael;\n\t\t\tif H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:\n\t\t\t\tnow final-warning-given is true;\n\t\t\t\tsay \"[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time.\"\n\nTo update familiarity of (P - a person):\n\tif P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:\n\t\tnow P is familiar;\n\t\tsay \"[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]\".\n\nTo say address of (P - a person):\n\tif P is familiar:\n\t\tsay \"[affectionate nickname of P]\";\n\totherwise:\n\t\tsay \"[nickname of P]\".\n\nSection 3 - Dialogue tiers and their unlock conditions\n\nTo decide whether tier (N - a number) is open for (P - a person):\n\tif the attitude of P is not friendly:\n\t\tdecide no;\n\tif N is greater than the last stage of P:\n\t\tdecide no;\n\tif P is Mira:\n\t\tif N is 3 and tablet-read is false:\n\t\t\tdecide no;\n\t\tif N is 4 and page-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Kael is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Mira is unromanced:\n\t\t\tdecide no;\n\totherwise:\n\t\tif N is 4 and compass-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Mira is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Kael is unromanced:\n\t\t\tdecide no;\n\tdecide yes.\n\nSection 4 - Talking (numbered choices, chained menus)\n\nChatting is an action applying to one thing.\nUnderstand \"talk to [someone]\" as chatting.\nUnderstand \"chat with [someone]\" as chatting.\nUnderstand \"speak to [someone]\" as chatting.\n\nPicking is an action applying to one number.\nUnderstand \"[number]\" as picking.\n\nCheck chatting when the noun is yourself:\n\tsay \"You mutter something to yourself. It does not help.\" instead.\n\nCheck chatting when the talk stage of the talk partner is not 0:\n\tsay \"[The talk partner] is waiting for your answer. Type the number of your choice.\" instead.\n\n[ A talk starts at the next unfinished tier if it is open. ]\nCarry out chatting:\n\tnow the talk partner is the noun;\n\tlet T be the progress of the noun plus 1;\n\tif tier T is open for the noun:\n\t\tnow the talk stage of the noun is T;\n\totherwise:\n\t\tnow the talk stage of the noun is 0.\n\nReport chatting:\n\tif the talk stage of the noun is not 0:\n\t\tshow the menu for the noun;\n\totherwise:\n\t\tshow the idle line for the noun.\n\nBefore going when the talk stage of the talk partner is not 0:\n\tsay \"You can't just walk away mid-conversation. Type the number of your choice.\" instead.\n\nCheck picking when the talk stage of the talk partner is 0 and tune-menu-open is false:\n\tsay \"There is nothing to choose right now.\" instead.\n\nCheck picking when the number understood is less than 1 or the number understood is greater than 3:\n\tsay \"Choose 1, 2 or 3.\" instead.\n\n[ Runs after the reaction text from part B. It records the finished tier and moves on\n  to the next one if its condition is met, otherwise it ends the conversation. ]\nTo finish the dialogue step:\n\tnow the progress of the talk partner is the talk stage of the talk partner;\n\tupdate familiarity of the talk partner;\n\tlet T be the progress of the talk partner plus 1;\n\tif tier T is open for the talk partner:\n\t\tnow the talk stage of the talk partner is T;\n\t\tsay \"[paragraph break]\";\n\t\tshow the menu for the talk partner;\n\totherwise:\n\t\tnow the talk stage of the talk partner is 0;\n\t\tsay \"[paragraph break]\";\n\t\tshow the farewell for the talk partner.\n\nLast carry out picking rule:\n\tif tune-menu-open is true:\n\t\tnow tune-menu-open is false;\n\totherwise:\n\t\tfinish the dialogue step.\n\nSection 5 - Gifts\n\nInstead of giving something to someone when the attitude of the second noun is not friendly:\n\tsay \"[The second noun] does not seem interested in anything you have to offer.\" instead.\n\nInstead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:\n\tmove the noun to the second noun;\n\traise affection of the second noun by 2;\n\tshow the gift reaction for the second noun;\n\tupdate familiarity of the second noun.\n\nSection 6 - Confession (the point of no return)\n\nConfessing is an action applying to one thing.\nUnderstand \"confess to [someone]\" as confessing.\nUnderstand \"confess my love to [someone]\" as confessing.\n\nCheck confessing when the noun is yourself:\n\tsay \"That would be a very short conversation.\" instead.\n\nCheck confessing when the noun is romanced:\n\tsay \"You have already told [the noun] how you feel.\" instead.\n\nCheck confessing when the attitude of the noun is not friendly:\n\tsay \"[The noun] will not even look at you.\" instead.\n\nCheck confessing when the affection of the noun is less than 8:\n\tsay \"It is too soon. [The noun] would not understand.\" instead.\n\n[ The rival reacts: hostile if they were already close, indifferent otherwise. ]\nCarry out confessing:\n\tnow the noun is romanced;\n\tlet R be the rival of the noun;\n\tif the affection of R is at least 6:\n\t\tnow the attitude of R is hostile;\n\totherwise:\n\t\tnow the attitude of R is indifferent.\n\nSection 7 - Leaving the island (the player chooses when)\n\nDeparting is an action applying to nothing.\nUnderstand \"sail away\" or \"sail\" or \"row away\" or \"depart\" or \"leave the island\" as departing.\n\nCheck departing when the player is not in the Cove:\n\tsay \"You would need a boat for that. Perhaps there is one somewhere along the coast.\" instead.\n\nCheck departing when the talk stage of the talk partner is not 0:\n\tsay \"Finish the conversation first. Type the number of your choice.\" instead.\n\nCarry out departing:\n\tsay \"This is it. Once you sail, you will not come back. Leave the island for good? \";\n\tif the player consents:\n\t\tconclude the story;\n\totherwise:\n\t\tsay \"You step back from the boat. There is still time.\"\n\nTo conclude the story:\n\tif triangle-collapse is true:\n\t\tend the story saying \"At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.\";\n\totherwise if Mira is romanced:\n\t\tif Mira is fulfilled:\n\t\t\tend the story finally saying \"Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.\";\n\totherwise if Kael is romanced:\n\t\tif Kael is fulfilled:\n\t\t\tend the story finally saying \"Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Kael sail away at dawn, his music carrying across the water.\";\n\totherwise:\n\t\tif tablet-read is true or logbook-read is true:\n\t\t\tend the story saying \"You leave the island alone, carrying its warning. You will never forget it.\";\n\t\totherwise:\n\t\t\tend the story saying \"You leave the island alone, and forget it by morning.\"\n\nPart B - Content\n\nSection 8 - World\n\nThe Beach is a room. \"You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.\"\nThe Cave is north of the Beach. \"The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.\"\nThe Shrine is north of the Cave. \"Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls.\"\nThe Cliff is east of the Beach. \"Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut.\"\nThe Cove is below the Cliff. \"A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY.\"\nThe Tidepools are south of the Beach. \"Shallow pools glitter between black rocks. A narrow channel winds on to the south.\"\nThe Spring is south of the Tidepools. \"A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea.\"\nThe Wreck is west of the Beach. \"The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck.\"\nThe Lighthouse is a room. \"The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window.\"\n\nThe iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.\nThe brass key unlocks the iron door.\n\nInstead of going down when the player is in the Cliff and cove-found is false:\n\tsay \"The cliff drops away in sheer rock. You see no way down.\"\n\nThe silver amulet is in the Beach. \"A silver amulet glints between the pebbles.\"\nThe description of the silver amulet is \"A tarnished amulet engraved with the same symbols you saw in the cave.\"\n\nThe sea-glass shard is in the Tidepools. \"A shard of green sea-glass catches the light.\"\nThe description of the sea-glass shard is \"Smooth and green, worn round by the waves.\"\n\nThe weathered compass is in the Spring. \"A weathered compass lies half-buried in the sand beneath the water.\"\nThe description of the weathered compass is \"Scratched initials are worn into the brass back. The needle still swings toward the sea.\"\n\nCarry out taking the weathered compass:\n\tnow compass-found is true.\n\nThe rusted chest is a closed openable container in the Wreck. It is fixed in place.\nThe brass key is in the rusted chest.\nThe description of the brass key is \"A small brass key, green at the edges.\"\n\nThe writing desk is a supporter in the Lighthouse. It is fixed in place.\nThe torn journal page is on the writing desk. \"A torn journal page lies on the desk.\"\nThe description of the torn journal page is \"A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast.\"\n\nCarry out taking the torn journal page:\n\tnow page-found is true.\n\nThe logbook is on the writing desk. It is fixed in place.\nThe description of the logbook is \"The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'\"\n\nCarry out examining the logbook:\n\tnow logbook-read is true;\n\treveal the hidden path.\n\nThe stone tablet is in the Shrine. It is fixed in place.\nThe description of the stone tablet is \"You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret.\"\n\nCarry out examining the stone tablet:\n\tnow tablet-read is true.\n\nThe cave wall is in the Cave. It is scenery.\nUnderstand \"symbols\" or \"carvings\" or \"wall\" or \"walls\" as the cave wall.\n\nInstead of examining the cave wall:\n\tif tablet-read is true:\n\t\tif cove-found is false:\n\t\t\treveal the hidden path;\n\t\t\tsay \"With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.\";\n\t\totherwise:\n\t\t\tsay \"The spiral still points east, toward the cliff and the hidden path below it.\";\n\totherwise:\n\t\tsay \"Spirals and wavy lines wind across the stone. They mean nothing to you yet.\";\n\ttranslate the cave wall.\n\nThe wooden boat is in the Cove. It is scenery.\nThe description of the wooden boat is \"A small wooden boat, patched but sound. Its oars are neatly stowed.\"\n\nInstead of giving the weathered compass to Kael:\n\tsay \"Better to tell Kael where you found it first. Try talking to him.\"\n\nInstead of giving the torn journal page to Mira:\n\tsay \"Mira should hear where you found it first. Try talking to her.\"\n\nMira is a woman in the Cave.\nThe description of Mira is \"A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back.\"\n\nKael is a man in the Beach.\nThe description of Kael is \"A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax.\"\n\nWhen play begins:\n\tnow the favorite gift of Mira is the silver amulet;\n\tnow the favorite gift of Kael is the sea-glass shard;\n\tnow the last stage of Mira is 6;\n\tnow the last stage of Kael is 6;\n\tnow the nickname of Mira is \"stranger\";\n\tnow the affectionate nickname of Mira is \"wanderer\";\n\tnow the nickname of Kael is \"castaway\";\n\tnow the affectionate nickname of Kael is \"little tide\";\n\tsay \"You wake up on a beach with no memory of how you got here.[paragraph break]\".\n\nSection 9 - Menus (one phrase for all characters)\n\nTo show the menu for (P - a person):\n\tif P is Mira:\n\t\tif the talk stage of Mira is 1:\n\t\t\tsay \"Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.\";\n\t\totherwise if the talk stage of Mira is 2:\n\t\t\tsay \"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.\";\n\t\totherwise if the talk stage of Mira is 3:\n\t\t\tsay \"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.\";\n\t\totherwise if the talk stage of Mira is 4:\n\t\t\tsay \"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.\";\n\t\totherwise if the talk stage of Mira is 5:\n\t\t\tsay \"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.\";\n\t\totherwise if the talk stage of Mira is 6:\n\t\t\tsay \"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.\";\n\totherwise if P is Kael:\n\t\tif the talk stage of Kael is 1:\n\t\t\tsay \"Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.\";\n\t\totherwise if the talk stage of Kael is 2:\n\t\t\tsay \"Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.\";\n\t\totherwise if the talk stage of Kael is 3:\n\t\t\tsay \"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.\";\n\t\totherwise if the talk stage of Kael is 4:\n\t\t\tsay \"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.\";\n\t\totherwise if the talk stage of Kael is 5:\n\t\t\tsay \"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.\";\n\t\totherwise if the talk stage of Kael is 6:\n\t\t\tsay \"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time.\"\n\nSection 10 - Idle lines, farewells, hints and reactions to gifts\n\nTo show the idle line for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif Mira is fulfilled:\n\t\t\tsay \"Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'\";\n\t\totherwise:\n\t\t\tsay \"Mira smiles. 'I think we've said everything for now.'\";\n\t\t\tshow the waiting hint for Mira;\n\t\t\tif the affection of Mira is at least 8 and Mira is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)\";\n\t\tshow the teaching hint for Mira;\n\totherwise if P is Kael:\n\t\tif Kael is fulfilled:\n\t\t\tsay \"Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'\";\n\t\totherwise:\n\t\t\tsay \"Kael grins. 'Come find me when you have a new story, [address of Kael].'\";\n\t\t\tshow the waiting hint for Kael;\n\t\t\tif the affection of Kael is at least 8 and Kael is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)\";\n\t\tshow the teaching hint for Kael.\n\nTo show the cold shoulder for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira does not look up from the wall. 'We have nothing more to say to each other.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael turns his back and plays a harsh, broken chord.\"\n\nTo show the distant line for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.\";\n\totherwise if P is Kael:\n\t\tsay \"Kael nods without breaking his melody. 'Castaway,' he says, and nothing more.\"\n\nTo show the farewell for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif the affection of Mira is at least 4:\n\t\t\tsay \"Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.\";\n\t\totherwise:\n\t\t\tsay \"Mira turns back to the wall and does not look at you again.\";\n\t\tshow the waiting hint for Mira;\n\totherwise if P is Kael:\n\t\tsay \"Kael returns to his instrument, and a soft melody drifts across the beach.\";\n\t\tshow the waiting hint for Kael.\n\n[ Tells the player what a locked tier is waiting for. ]\nTo show the waiting hint for (P - a person):\n\tlet T be the progress of P plus 1;\n\tif P is Mira:\n\t\tif T is 3:\n\t\t\tsay \" 'I wonder what is written on that tablet in the shrine,' she murmurs.\";\n\t\totherwise if T is 4:\n\t\t\tsay \" 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'\";\n\totherwise if P is Kael:\n\t\tif T is 4:\n\t\t\tsay \" 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'\"\n\nTo show the gift reaction for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'\"\n\nTo show the rival reaction for (P - a person):\n\tlet R be the rival of P;\n\tif the attitude of R is hostile:\n\t\tsay \"[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.\";\n\totherwise:\n\t\tsay \"[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again.\"\n\nSection 11 - Mira's reactions\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 1:\n\tif the number understood is 1:\n\t\tsay \"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'\";\n\t\traise affection of Mira by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"She smiles, caught off guard. 'Nobody ever notices.'\";\n\t\traise affection of Mira by 2;\n\totherwise:\n\t\tsay \"She shrugs and turns back to the wall.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 2:\n\tif the number understood is 1:\n\t\tsay \"'Really?' She hands you a piece of charcoal. 'Start with the left column.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'I was a cartographer,' she says. 'I think. It is hard to remember.'\";\n\t\traise affection of Mira by 1;\n\totherwise:\n\t\tsay \"'Funny,' she says flatly.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 3:\n\tif the number understood is 1:\n\t\tsay \"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.\";\n\t\tdecrease the affection of Mira by 1;\n\totherwise:\n\t\tsay \"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'\";\n\t\traise affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 4:\n\tif the number understood is 1:\n\t\tsay \"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'\";\n\t\traise affection of Mira by 3;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.\";\n\t\traise affection of Mira by 2;\n\t\treveal the hidden path;\n\totherwise:\n\t\tsay \"Her face closes like a door. 'Then keep your secrets.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 5:\n\tif the number understood is 1:\n\t\tsay \"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'\";\n\t\traise affection of Mira by 3;\n\totherwise:\n\t\tsay \"'Of course,' she says coldly. 'It is none of my business.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 6:\n\tif the number understood is 1:\n\t\tsay \"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'\";\n\t\tnow Mira is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'\";\n\t\tnow Mira is fulfilled;\n\totherwise:\n\t\tsay \"She nods, though something dims behind her eyes. 'I understand. I will wait.'\"\n\nReport confessing when the noun is Mira:\n\tsay \"Mira takes your hand. 'I feel the same, [address of Mira],' she says.\";\n\tshow the rival reaction for Mira.\n\nSection 12 - Kael's reactions\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 1:\n\tif the number understood is 1:\n\t\tsay \"'Then we have something in common,' he says, and the grin softens.\";\n\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"He laughs, surprised and pleased. 'Most people just ask me to stop.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"He shrugs and strums something low and mournful.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 2:\n\tif the number understood is 1:\n\t\tsay \"He places your fingers on the strings. 'Slowly. Let the sound find you.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'It was my father's,' he says. 'It points to the sea when I am lost.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"His golden eyes narrow. 'Careful what you say on my beach.'\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 3:\n\tif the number understood is 1:\n\t\tsay \"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'\";\n\t\traise affection of Kael by 2;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Fair enough,' he says. 'The tide will wait.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"He nods slowly, hiding something behind the smile. 'Of course.'\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 4:\n\tif the number understood is 1:\n\t\tif the player carries the weathered compass:\n\t\t\tmove the weathered compass to Kael;\n\t\t\tsay \"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'\";\n\t\t\traise affection of Kael by 3;\n\t\totherwise:\n\t\t\tsay \"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'\";\n\t\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 5:\n\tif the number understood is 1:\n\t\tsay \"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.\";\n\t\traise affection of Kael by 3;\n\totherwise:\n\t\tsay \"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 6:\n\tif the number understood is 1:\n\t\tsay \"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.\";\n\t\tnow Kael is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.\";\n\t\tnow Kael is fulfilled;\n\totherwise:\n\t\tsay \"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.\"\n\nReport confessing when the noun is Kael:\n\tsay \"Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.\";\n\tshow the rival reaction for Kael.\n\nSection 13 - Lessons, skills and practice\n\n[ Skills are taught once affection reaches 6.\n  Mira teaches cartography, glyph reading and the ancient language.\n  Kael teaches music (clay ocarina, reed pipe, silver flute).\n  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]\n\nLearning is an action applying to one topic.\nUnderstand \"learn [text]\" as learning.\nUnderstand \"study [text]\" as learning.\n\nCarry out learning:\n\tif the player's command includes \"cartography\" or the player's command includes \"map\" or the player's command includes \"maps\":\n\t\trun the cartography lesson;\n\totherwise if the player's command includes \"glyph\" or the player's command includes \"glyphs\" or the player's command includes \"signs\":\n\t\trun the glyph lesson;\n\totherwise if the player's command includes \"ancient\" or the player's command includes \"language\" or the player's command includes \"tongue\":\n\t\trun the ancient lesson;\n\totherwise if the player's command includes \"music\" or the player's command includes \"ocarina\" or the player's command includes \"pipe\" or the player's command includes \"flute\" or the player's command includes \"instrument\":\n\t\trun the music lesson;\n\totherwise:\n\t\tsay \"You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you.\"\n\nTo run the cartography lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you cartography, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if cartography-level is 0:\n\t\tnow cartography-level is 1;\n\t\tsay \"Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'\";\n\totherwise if cartography-level is 1:\n\t\tif rooms-charted is less than 4:\n\t\t\tsay \"'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 2;\n\t\t\tsay \"Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'\";\n\totherwise if cartography-level is 2:\n\t\tif rooms-charted is less than 8:\n\t\t\tsay \"'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 3;\n\t\t\tsay \"Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about maps.\"\n\nTo run the glyph lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you to read the old signs, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if glyph-level is 0:\n\t\tnow glyph-level is 1;\n\t\tsay \"Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'\";\n\totherwise if glyph-level is 1:\n\t\tif glyphs-read is less than 2:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 2;\n\t\t\tsay \"Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'\";\n\totherwise if glyph-level is 2:\n\t\tif glyphs-read is less than 4:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 3;\n\t\t\tsay \"Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the signs.\"\n\nTo run the ancient lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you the ancient language, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if manuscript-shown is false:\n\t\tsay \"'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'\";\n\totherwise if ancient-level is 0:\n\t\tnow ancient-level is 1;\n\t\tsay \"'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'\";\n\totherwise if ancient-level is 1:\n\t\tif translations-done is less than 2:\n\t\t\tsay \"'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 2;\n\t\t\tsay \"Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'\";\n\totherwise if ancient-level is 2:\n\t\tif translations-done is less than 4:\n\t\t\tsay \"'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 3;\n\t\t\tsay \"'Perfect,' Mira breathes. 'You speak it as the keepers did.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the old tongue.\"\n\nTo run the music lesson:\n\tif Kael is not in the location:\n\t\tsay \"Only Kael can teach you to play, and he is not here.\";\n\totherwise if the attitude of Kael is not friendly:\n\t\tsay \"Kael will not teach you anything right now.\";\n\totherwise if the affection of Kael is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'\";\n\totherwise if music-level is 0:\n\t\tif the player carries the clay ocarina:\n\t\t\tnow music-level is 1;\n\t\t\tsay \"Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'\";\n\t\totherwise:\n\t\t\tsay \"'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'\";\n\totherwise if music-level is 1:\n\t\tif the player carries the reed pipe:\n\t\t\tnow music-level is 2;\n\t\t\tsay \"He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.\";\n\t\totherwise:\n\t\t\tsay \"'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'\";\n\totherwise if music-level is 2:\n\t\tif the player carries the silver flute:\n\t\t\tnow music-level is 3;\n\t\t\tsay \"Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.\";\n\t\totherwise:\n\t\t\tsay \"'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'\";\n\totherwise:\n\t\tsay \"'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'\"\n\nTo settle the ruins door:\n\tif cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:\n\t\tnow ruins-door-revealed is true;\n\t\tmove the stone door to the Ruins;\n\t\tsay \"[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look.\"\n\nTo show the teaching hint for (P - a person):\n\tif P is Mira and the affection of Mira is at least 6:\n\t\tif cartography-level is less than 3 or glyph-level is less than 3:\n\t\t\tsay \" 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)\";\n\t\tif manuscript-shown is true and ancient-level is less than 3:\n\t\t\tsay \" (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)\";\n\totherwise if P is Kael and the affection of Kael is at least 6:\n\t\tif music-level is less than 3:\n\t\t\tsay \" 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)\";\n\t\tif Kael carries the glass bottle and the affection of Kael is at least 7:\n\t\t\tsay \" His hand rests on the glass bottle at his belt, as if he were deciding something.\"\n\nChecking skills is an action out of world.\nUnderstand \"skills\" as checking skills.\n\nCarry out checking skills:\n\tsay \"Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done].\"\n\nSection 14 - Practising the skills\n\nCharting is an action applying to nothing.\nUnderstand \"draw map\" or \"chart\" or \"chart area\" or \"map area\" as charting.\n\nCheck charting when cartography-level is 0:\n\tsay \"You have no idea how to chart a place properly. Perhaps someone could teach you.\" instead.\n\nCheck charting when the location is charted:\n\tsay \"You have already charted this place.\" instead.\n\nCarry out charting:\n\tnow the location is charted;\n\tincrease rooms-charted by 1;\n\tsay \"You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)\";\n\tif the location is the Wreck and the reed pipe is off-stage:\n\t\tmove the reed pipe to the Wreck;\n\t\tsay \"[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth.\"\n\nDeciphering is an action applying to nothing.\nUnderstand \"read signs\" or \"read glyphs\" or \"read carvings\" or \"decipher\" or \"decipher signs\" as deciphering.\n\nCheck deciphering when glyph-level is 0:\n\tsay \"The carvings are only scratches to you. Perhaps someone could teach you to read them.\" instead.\n\nCheck deciphering when the location is bare:\n\tsay \"You see nothing carved here.\" instead.\n\nCheck deciphering when the location is deciphered:\n\tsay \"You have already read everything carved here.\" instead.\n\nCheck deciphering when the location is the Lighthouse and glyph-level is less than 2:\n\tsay \"The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill.\" instead.\n\nCarry out deciphering:\n\tnow the location is deciphered;\n\tincrease glyphs-read by 1;\n\tif the location is the Cave:\n\t\tsay \"The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Shrine:\n\t\tsay \"Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Wreck:\n\t\tsay \"Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Lighthouse:\n\t\tsay \"Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)\";\n\t\tif the silver flute is off-stage:\n\t\t\tmove the silver flute to the Lighthouse;\n\totherwise if the location is the Ruins:\n\t\tsay \"The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)\"\n\nPlaying is an action applying to one thing.\nUnderstand \"play [something]\" as playing.\n\nCheck playing when the noun is not an instrument:\n\tsay \"You cannot play that.\" instead.\n\nCheck playing when the player does not carry the noun:\n\tsay \"You need to be holding it first.\" instead.\n\nCheck playing when the difficulty of the noun is greater than music-level:\n\tsay \"You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet.\" instead.\n\nCarry out playing:\n\tif the player is in the Grove:\n\t\tnow tune-menu-open is true;\n\t\tnow the tune instrument is the noun.\n\nReport playing:\n\tif the player is in the Grove:\n\t\tsay \"You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.\";\n\totherwise:\n\t\tsay \"You play a few notes on [the noun]. The wind carries them away over the island.\"\n\nCarry out picking when tune-menu-open is true:\n\tif the number understood is the correct tune of the tune instrument:\n\t\tsay \"The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.\";\n\t\tif the tune instrument is the silver flute and dividers-delivered is false:\n\t\t\tnow dividers-delivered is true;\n\t\t\tmove the brass dividers to the Grove;\n\t\t\tsay \"[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.\";\n\totherwise:\n\t\tsay \"The songbird tilts its head and stays silent. Perhaps that was not the right tune.\"\n\nBefore going when tune-menu-open is true:\n\tnow tune-menu-open is false.\n\nSpeaking is an action applying to one topic.\nUnderstand \"say [text]\" as speaking.\nUnderstand \"speak [text]\" as speaking.\n\nCheck speaking when the player is not in the Ruins:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when ruins-door-revealed is false:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when vault-open is true:\n\tsay \"The stone door already stands open.\" instead.\n\nCheck speaking when the player's command does not include \"sael ruun varen\":\n\tsay \"Your words fade, unanswered.\" instead.\n\nCheck speaking when ancient-phrase-known is false:\n\tsay \"The words feel empty in your mouth, as if you were repeating a sound without understanding it.\" instead.\n\nCarry out speaking:\n\tnow vault-open is true.\n\nReport speaking:\n\tsay \"As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond.\"\n\nSection 15 - Expansion: new places and things\n\nThe Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.\n\nThe Grove is west of the Shrine. \"Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch.\"\nThe Ruins are east of the Shrine. \"Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine.\"\nThe Vault is east of the Ruins. \"A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient.\"\n\nBefore going east when the player is in the Ruins and vault-open is false:\n\tsay \"Only solid wall lies that way.\" instead.\n\nThe songbird is in the Grove. It is scenery.\nThe description of the songbird is \"A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune.\"\n\nThe stone door is a thing. It is scenery.\nThe description of the stone door is \"A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you.\"\n\nInstead of opening the stone door when vault-open is false:\n\tsay \"The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you.\"\n\nInstead of pushing the stone door when vault-open is false:\n\tsay \"You throw your weight against the stone door. It does not move at all.\"\n\nInstead of pulling the stone door when vault-open is false:\n\tsay \"There is nothing to grip. The stone door does not move.\"\n\nThe clay ocarina is an instrument in the Shrine. \"A clay ocarina rests on a flat stone.\"\nThe description of the clay ocarina is \"A palm-sized clay ocarina with four finger holes, glazed the color of the sea.\"\nThe difficulty of the clay ocarina is 1.\nThe correct tune of the clay ocarina is 2.\n\nThe reed pipe is an instrument.\nThe initial appearance of the reed pipe is \"A reed pipe lies wrapped in oilcloth beneath the keel.\"\nThe description of the reed pipe is \"A shepherd's reed pipe of seven hollow tubes, bound with waxed thread.\"\nThe difficulty of the reed pipe is 2.\nThe correct tune of the reed pipe is 3.\n\nThe silver flute is an instrument.\nThe initial appearance of the silver flute is \"A silver flute lies wrapped in cloth behind a loose stone.\"\nThe description of the silver flute is \"A slender silver flute, tarnished but sound. Delicate glyphs run along its length.\"\nThe difficulty of the silver flute is 3.\nThe correct tune of the silver flute is 1.\n\nThe brass dividers are a thing.\nThe initial appearance of the brass dividers is \"Something small and bright glints in the grass: a pair of brass dividers.\"\nThe description of the brass dividers is \"A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg.\"\n\nThe worn songbook is in the Vault. \"A worn songbook lies on a stone shelf.\"\nThe description of the worn songbook is \"A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line.\"\n\nThe glass bottle is a closed openable container. It is carried by Kael.\nThe description of the glass bottle is \"A small bottle of thick green glass, stoppered with wax.\"\nThe manuscript is in the glass bottle.\nThe description of the manuscript is \"A brittle sheet covered in dense, flowing script. It is clearly very old.\"\n\nCarry out taking the manuscript:\n\tnow manuscript-found is true.\n\nInstead of asking Kael for the glass bottle when Kael carries the glass bottle:\n\tif the attitude of Kael is not friendly:\n\t\tsay \"Kael will not even look at you.\";\n\totherwise if the affection of Kael is less than 7:\n\t\tsay \"Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'\";\n\totherwise:\n\t\tmove the glass bottle to the player;\n\t\tsay \"Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands.\"\n\nInstead of showing the manuscript to Mira when the player carries the manuscript:\n\tif the attitude of Mira is not friendly:\n\t\tsay \"Mira will not even look at it.\";\n\totherwise if manuscript-shown is true:\n\t\tsay \"Mira has already studied the manuscript.\";\n\totherwise:\n\t\tnow manuscript-shown is true;\n\t\tsay \"Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'\"\n\nReport examining the manuscript when ancient-level is 0:\n\tsay \"You cannot read a word of it. Perhaps Mira would recognize the script.\"\n\nReport examining the manuscript when ancient-level is at least 1:\n\tif manuscript-translated is false:\n\t\tnow manuscript-translated is true;\n\t\tincrease translations-done by 1;\n\tnow ancient-phrase-known is true;\n\tsay \"The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory.\"\n\nReport examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:\n\tnow tablet-translated is true;\n\tincrease translations-done by 1;\n\tsay \"With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'\"\n\nReport examining the logbook when ancient-level is at least 1 and logbook-translated is false:\n\tnow logbook-translated is true;\n\tincrease translations-done by 1;\n\tsay \"Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten.\"\n\nTo translate the cave wall:\n\tif ancient-level is at least 1 and wall-translated is false:\n\t\tnow wall-translated is true;\n\t\tincrease translations-done by 1;\n\t\tsay \"[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'\"\n\nInstead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:\n\tmove the brass dividers to Mira;\n\tnow dividers-returned is true;\n\traise affection of Mira by 3;\n\tsay \"Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'\";\n\tupdate familiarity of Mira.\n\nInstead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:\n\tmove the worn songbook to Kael;\n\tnow songbook-returned is true;\n\traise affection of Kael by 3;\n\tsay \"Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'\";\n\tupdate familiarity of Kael.\n\nPart C - Debug and tests (remove before release)\n\nChecking mood is an action out of world.\nUnderstand \"mood\" as checking mood.\n\nCarry out checking mood:\n\tsay \"Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if].\"\n\nTest mira-route with \"north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes\".\nTest kael-route with \"south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes\".\nTest triangle with \"take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes\".\nTest alone with \"talk to kael / 3 / 3 / 1 / east / down / sail away / yes\".\nTest lore-alone with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / yes\".\nTest logbook-route with \"west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes\".\nTest hidden-cove with \"east / down / sail away / mood\".\nTest no-return with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west\".\nTest gated with \"north / talk to mira / 2 / 1 / talk to mira / mood\".\nTest too-soon with \"north / talk to mira / 2 / confess to mira / mood\".\nTest bad-choices with \"north / talk to mira / 3 / 3 / mood\".\nTest nickname with \"north / talk to mira / 2 / 1 / mood\".\nTest ruins-route with \"south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes\".\nTest lesson-locked with \"north / talk to mira / 2 / 1 / learn cartography / skills\".\nTest hidden-things with \"learn cartography / draw map / play ocarina / say sael ruun varen\".","attribution":"Past chat","category":"memory","retrieval_origin":"pca","type":"grouped_webpages"}},{"citation_uuid":"1827cdba-cb91-4454-8a24-b107e15800f1","feedback":null,"deleted":false,"retrieval_origin":"pca","citation":{"matched_text":"","start_idx":0,"end_idx":0,"alt":"","refs":[],"prompt_text":null,"title":"Audyt kodu Inform 7 (2)","url":"https://chatgpt.com/c/6b210be4-c44c-83eb-bb68-60982074b2b5","pub_date":1797290468.327931,"snippet":"\"The Lost Island\" by Your Name\n\n[ =====================================================\n  PART A - GENERIC RULES (work for ANY person)\n  PART B - CONTENT (world and per-character texts)\n  PART C - DEBUG AND TESTS\n\n  HOW RELATIONSHIPS WORK\n  - Each character has six dialogue tiers. A tier opens only when its\n    condition is met (see \"tier is open for\" in Part A).\n  - Affection goes from 0 to 10. When one character passes 6 and then 8,\n    the other character loses 1 point each time (rivalry).\n  - Confession needs affection 8. The rival then becomes indifferent\n    (affection below 6) or hostile (affection 6 or more).\n  - If BOTH characters reach 10 before any confession, the love triangle\n    collapses: both turn hostile, no romance and no final tier are possible,\n    and the only ending left is the lonely one.\n  ===================================================== ]\n\nPart A - Generic rules\n\nSection 1 - Relationship data\n\nAttitude is a kind of value. The attitudes are friendly, indifferent and hostile.\n\nA person has an attitude.\nA person can be romanced or unromanced. A person is usually unromanced.\nA person can be familiar or unfamiliar. A person is usually unfamiliar.\nA person can be warned or unwarned. A person is usually unwarned.\nA person can be fulfilled or unfulfilled. A person is usually unfulfilled.\nA person has a number called affection.\nA person has a number called talk stage.\nA person has a number called progress.\nA person has a number called last stage.\nA person has a number called drain level.\nA person has a thing called favorite gift.\nA person has some text called nickname.\nA person has some text called affectionate nickname.\n\nThe talk partner is a person that varies. The talk partner is Mira.\n\nTablet-read is a truth state that varies. Tablet-read is false.\nLogbook-read is a truth state that varies. Logbook-read is false.\nCove-found is a truth state that varies. Cove-found is false.\nCompass-found is a truth state that varies. Compass-found is false.\nPage-found is a truth state that varies. Page-found is false.\nTriangle-collapse is a truth state that varies. Triangle-collapse is false.\nFinal-warning-given is a truth state that varies. Final-warning-given is false.\n\nCartography-level is a number that varies. Cartography-level is 0.\nGlyph-level is a number that varies. Glyph-level is 0.\nAncient-level is a number that varies. Ancient-level is 0.\nMusic-level is a number that varies. Music-level is 0.\nRooms-charted is a number that varies. Rooms-charted is 0.\nGlyphs-read is a number that varies. Glyphs-read is 0.\nTranslations-done is a number that varies. Translations-done is 0.\n\nManuscript-found is a truth state that varies. Manuscript-found is false.\nManuscript-shown is a truth state that varies. Manuscript-shown is false.\nAncient-phrase-known is a truth state that varies. Ancient-phrase-known is false.\nRuins-door-revealed is a truth state that varies. Ruins-door-revealed is false.\nVault-open is a truth state that varies. Vault-open is false.\nTune-menu-open is a truth state that varies. Tune-menu-open is false.\nDividers-delivered is a truth state that varies. Dividers-delivered is false.\nDividers-returned is a truth state that varies. Dividers-returned is false.\nSongbook-returned is a truth state that varies. Songbook-returned is false.\nTablet-translated is a truth state that varies. Tablet-translated is false.\nWall-translated is a truth state that varies. Wall-translated is false.\nLogbook-translated is a truth state that varies. Logbook-translated is false.\nManuscript-translated is a truth state that varies. Manuscript-translated is false.\n\nAn instrument is a kind of thing.\nA thing has a number called difficulty.\nA thing has a number called correct tune.\nThe tune instrument is a thing that varies.\n\nA room can be charted or uncharted. A room is usually uncharted.\nA room can be carved or bare. A room is usually bare.\nA room can be deciphered or undeciphered. A room is usually undeciphered.\n\nTo decide which person is the rival of (P - a person):\n\tif P is Mira:\n\t\tdecide on Kael;\n\totherwise:\n\t\tdecide on Mira.\n\nTo reveal the hidden path:\n\tnow cove-found is true.\n\nSection 2 - Affection, rivalry and the love triangle\n\nTo raise affection of (P - a person) by (N - a number):\n\tlet R be the rival of P;\n\tincrease the affection of P by N;\n\tif the affection of P is greater than 10:\n\t\tnow the affection of P is 10;\n\tif P is unromanced:\n\t\tif the affection of P is at least 6 and the drain level of P is less than 1:\n\t\t\tnow the drain level of P is 1;\n\t\t\tdrain R because of P;\n\t\tif the affection of P is at least 8 and the drain level of P is less than 2:\n\t\t\tnow the drain level of P is 2;\n\t\t\tdrain R because of P;\n\tsettle the love triangle.\n\nTo drain (R - a person) because of (P - a person):\n\tif R is unromanced and the affection of R is greater than 0:\n\t\tdecrease the affection of R by 1;\n\t\tif R is unwarned:\n\t\t\tnow R is warned;\n\t\t\tsay \"[paragraph break][R] glances your way and says nothing. Something between you has cooled a little.\"\n\nTo settle the love triangle:\n\tif triangle-collapse is false and Mira is unromanced and Kael is unromanced:\n\t\tif the affection of Mira is at least 10 and the affection of Kael is at least 10:\n\t\t\tnow triangle-collapse is true;\n\t\t\tnow the attitude of Mira is hostile;\n\t\t\tnow the attitude of Kael is hostile;\n\t\t\tsay \"[paragraph break]Word travels fast on a small island. Mira and Kael have both come to understand how much the other means to you, and neither can forgive being only half of a choice. When you look for them again, both have turned away.\";\n\t\totherwise:\n\t\t\tlet H be the affection of Mira;\n\t\t\tif the affection of Kael is greater than H:\n\t\t\t\tnow H is the affection of Kael;\n\t\t\tif H is at least 8 and final-warning-given is false and Mira is familiar and Kael is familiar:\n\t\t\t\tnow final-warning-given is true;\n\t\t\t\tsay \"[paragraph break]The air between Mira and Kael has changed. You cannot give your heart to both of them, and the longer you wait, the less either will believe you. If you mean to choose, now is the time.\"\n\nTo update familiarity of (P - a person):\n\tif P is unfamiliar and the affection of P is at least 4 and the attitude of P is friendly:\n\t\tnow P is familiar;\n\t\tsay \"[paragraph break][italic type]From now on, [P] calls you [affectionate nickname of P].[roman type]\".\n\nTo say address of (P - a person):\n\tif P is familiar:\n\t\tsay \"[affectionate nickname of P]\";\n\totherwise:\n\t\tsay \"[nickname of P]\".\n\nSection 3 - Dialogue tiers and their unlock conditions\n\nTo decide whether tier (N - a number) is open for (P - a person):\n\tif the attitude of P is not friendly:\n\t\tdecide no;\n\tif N is greater than the last stage of P:\n\t\tdecide no;\n\tif P is Mira:\n\t\tif N is 3 and tablet-read is false:\n\t\t\tdecide no;\n\t\tif N is 4 and page-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Kael is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Mira is unromanced:\n\t\t\tdecide no;\n\totherwise:\n\t\tif N is 4 and compass-found is false:\n\t\t\tdecide no;\n\t\tif N is 5 and Mira is unfamiliar:\n\t\t\tdecide no;\n\t\tif N is 6 and Kael is unromanced:\n\t\t\tdecide no;\n\tdecide yes.\n\nSection 4 - Talking (numbered choices, chained menus)\n\nChatting is an action applying to one thing.\nUnderstand \"talk to [someone]\" as chatting.\nUnderstand \"chat with [someone]\" as chatting.\nUnderstand \"speak to [someone]\" as chatting.\n\nPicking is an action applying to one number.\nUnderstand \"[number]\" as picking.\n\nCheck chatting when the noun is yourself:\n\tsay \"You mutter something to yourself. It does not help.\" instead.\n\nCheck chatting when the talk stage of the talk partner is not 0:\n\tsay \"[The talk partner] is waiting for your answer. Type the number of your choice.\" instead.\n\n[ A talk starts at the next unfinished tier if it is open. ]\nCarry out chatting:\n\tnow the talk partner is the noun;\n\tlet T be the progress of the noun plus 1;\n\tif tier T is open for the noun:\n\t\tnow the talk stage of the noun is T;\n\totherwise:\n\t\tnow the talk stage of the noun is 0.\n\nReport chatting:\n\tif the talk stage of the noun is not 0:\n\t\tshow the menu for the noun;\n\totherwise:\n\t\tshow the idle line for the noun.\n\nBefore going when the talk stage of the talk partner is not 0:\n\tsay \"You can't just walk away mid-conversation. Type the number of your choice.\" instead.\n\nCheck picking when the talk stage of the talk partner is 0 and tune-menu-open is false:\n\tsay \"There is nothing to choose right now.\" instead.\n\nCheck picking when the number understood is less than 1 or the number understood is greater than 3:\n\tsay \"Choose 1, 2 or 3.\" instead.\n\n[ Runs after the reaction text from part B. It records the finished tier and moves on\n  to the next one if its condition is met, otherwise it ends the conversation. ]\nTo finish the dialogue step:\n\tnow the progress of the talk partner is the talk stage of the talk partner;\n\tupdate familiarity of the talk partner;\n\tlet T be the progress of the talk partner plus 1;\n\tif tier T is open for the talk partner:\n\t\tnow the talk stage of the talk partner is T;\n\t\tsay \"[paragraph break]\";\n\t\tshow the menu for the talk partner;\n\totherwise:\n\t\tnow the talk stage of the talk partner is 0;\n\t\tsay \"[paragraph break]\";\n\t\tshow the farewell for the talk partner.\n\nLast carry out picking rule:\n\tif tune-menu-open is true:\n\t\tnow tune-menu-open is false;\n\totherwise:\n\t\tfinish the dialogue step.\n\nSection 5 - Gifts\n\nInstead of giving something to someone when the attitude of the second noun is not friendly:\n\tsay \"[The second noun] does not seem interested in anything you have to offer.\" instead.\n\nInstead of giving something to someone when the player carries the noun and the attitude of the second noun is friendly and the favorite gift of the second noun is the noun:\n\tmove the noun to the second noun;\n\traise affection of the second noun by 2;\n\tshow the gift reaction for the second noun;\n\tupdate familiarity of the second noun.\n\nSection 6 - Confession (the point of no return)\n\nConfessing is an action applying to one thing.\nUnderstand \"confess to [someone]\" as confessing.\nUnderstand \"confess my love to [someone]\" as confessing.\n\nCheck confessing when the noun is yourself:\n\tsay \"That would be a very short conversation.\" instead.\n\nCheck confessing when the noun is romanced:\n\tsay \"You have already told [the noun] how you feel.\" instead.\n\nCheck confessing when the attitude of the noun is not friendly:\n\tsay \"[The noun] will not even look at you.\" instead.\n\nCheck confessing when the affection of the noun is less than 8:\n\tsay \"It is too soon. [The noun] would not understand.\" instead.\n\n[ The rival reacts: hostile if they were already close, indifferent otherwise. ]\nCarry out confessing:\n\tnow the noun is romanced;\n\tlet R be the rival of the noun;\n\tif the affection of R is at least 6:\n\t\tnow the attitude of R is hostile;\n\totherwise:\n\t\tnow the attitude of R is indifferent.\n\nSection 7 - Leaving the island (the player chooses when)\n\nDeparting is an action applying to nothing.\nUnderstand \"sail away\" or \"sail\" or \"row away\" or \"depart\" or \"leave the island\" as departing.\n\nCheck departing when the player is not in the Cove:\n\tsay \"You would need a boat for that. Perhaps there is one somewhere along the coast.\" instead.\n\nCheck departing when the talk stage of the talk partner is not 0:\n\tsay \"Finish the conversation first. Type the number of your choice.\" instead.\n\nCarry out departing:\n\tsay \"This is it. Once you sail, you will not come back. Leave the island for good? \";\n\tif the player consents:\n\t\tconclude the story;\n\totherwise:\n\t\tsay \"You step back from the boat. There is still time.\"\n\nTo conclude the story:\n\tif triangle-collapse is true:\n\t\tend the story saying \"At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.\";\n\totherwise if Mira is romanced:\n\t\tif Mira is fulfilled:\n\t\t\tend the story finally saying \"Mirabel stands beside you in the boat, the sailcloth map folded against her heart.[if dividers-returned is true] Her old brass dividers hang at her belt.[end if] Behind you, the island's forgetting loosens its grip, and for the first time in years she remembers every name she ever knew.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Mira sail away together. Behind you, the curse fades, though some of what she lost will never come back.\";\n\totherwise if Kael is romanced:\n\t\tif Kael is fulfilled:\n\t\t\tend the story finally saying \"Kael plays the finished song as the cove slips away behind you.[if songbook-returned is true] The songbook lies open on his knee, its last page finally complete.[end if] By the time the shore is a thin line, he has stopped trying to remember the missing verse, because you have given it a new ending.\";\n\t\totherwise:\n\t\t\tend the story finally saying \"You and Kael sail away at dawn, his music carrying across the water.\";\n\totherwise:\n\t\tif tablet-read is true or logbook-read is true:\n\t\t\tend the story saying \"You leave the island alone, carrying its warning. You will never forget it.\";\n\t\totherwise:\n\t\t\tend the story saying \"You leave the island alone, and forget it by morning.\"\n\nPart B - Content\n\nSection 8 - World\n\nThe Beach is a room. \"You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.\"\nThe Cave is north of the Beach. \"The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.\"\nThe Shrine is north of the Cave. \"Moss covers a ring of standing stones. A stone tablet leans against the largest one. Paths lead west into a grove and east toward broken walls.\"\nThe Cliff is east of the Beach. \"Wind howls at the edge of the cliff.[if cove-found is true] A steep path leads down to a hidden cove.[end if] A crumbling lighthouse stands to the north, its iron door shut.\"\nThe Cove is below the Cliff. \"A small wooden boat rests on the sand, its oars neatly stowed. Whenever you are ready, you could SAIL AWAY.\"\nThe Tidepools are south of the Beach. \"Shallow pools glitter between black rocks. A narrow channel winds on to the south.\"\nThe Spring is south of the Tidepools. \"A clear freshwater pool lies among the rocks, fed by a tide channel that comes and goes with the sea.\"\nThe Wreck is west of the Beach. \"The hull of an old ship lies on its side, half-buried in sand. A rusted chest is wedged beneath the deck.\"\nThe Lighthouse is a room. \"The keeper left in a hurry. A spiral staircase climbs into darkness, and a writing desk stands beneath the single window.\"\n\nThe iron door is north of the Cliff and south of the Lighthouse. It is a door. It is closed, locked and lockable.\nThe brass key unlocks the iron door.\n\nInstead of going down when the player is in the Cliff and cove-found is false:\n\tsay \"The cliff drops away in sheer rock. You see no way down.\"\n\nThe silver amulet is in the Beach. \"A silver amulet glints between the pebbles.\"\nThe description of the silver amulet is \"A tarnished amulet engraved with the same symbols you saw in the cave.\"\n\nThe sea-glass shard is in the Tidepools. \"A shard of green sea-glass catches the light.\"\nThe description of the sea-glass shard is \"Smooth and green, worn round by the waves.\"\n\nThe weathered compass is in the Spring. \"A weathered compass lies half-buried in the sand beneath the water.\"\nThe description of the weathered compass is \"Scratched initials are worn into the brass back. The needle still swings toward the sea.\"\n\nCarry out taking the weathered compass:\n\tnow compass-found is true.\n\nThe rusted chest is a closed openable container in the Wreck. It is fixed in place.\nThe brass key is in the rusted chest.\nThe description of the brass key is \"A small brass key, green at the edges.\"\n\nThe writing desk is a supporter in the Lighthouse. It is fixed in place.\nThe torn journal page is on the writing desk. \"A torn journal page lies on the desk.\"\nThe description of the torn journal page is \"A page torn from a keeper's log, covered in a neat, anxious hand. Half of it is a map of the coast.\"\n\nCarry out taking the torn journal page:\n\tnow page-found is true.\n\nThe logbook is on the writing desk. It is fixed in place.\nThe description of the logbook is \"The last entries are written in a failing hand. 'Day forty. I forgot my daughter's name today.' Further down: 'There is a boat in the cove beneath the cliff. The path starts where the wind goes quiet. I will not leave while there is still someone to warn.'\"\n\nCarry out examining the logbook:\n\tnow logbook-read is true;\n\treveal the hidden path.\n\nThe stone tablet is in the Shrine. It is fixed in place.\nThe description of the stone tablet is \"You brush off the moss. The symbols spell out a warning: those who stay on the island forget themselves, and those who leave carry its secret.\"\n\nCarry out examining the stone tablet:\n\tnow tablet-read is true.\n\nThe cave wall is in the Cave. It is scenery.\nUnderstand \"symbols\" or \"carvings\" or \"wall\" or \"walls\" as the cave wall.\n\nInstead of examining the cave wall:\n\tif tablet-read is true:\n\t\tif cove-found is false:\n\t\t\treveal the hidden path;\n\t\t\tsay \"With the tablet's warning fresh in your mind, the spirals finally make sense. They wind inward toward the east, where a line of wave marks ends at the cliff. There must be a hidden path down to the sea.\";\n\t\totherwise:\n\t\t\tsay \"The spiral still points east, toward the cliff and the hidden path below it.\";\n\totherwise:\n\t\tsay \"Spirals and wavy lines wind across the stone. They mean nothing to you yet.\";\n\ttranslate the cave wall.\n\nThe wooden boat is in the Cove. It is scenery.\nThe description of the wooden boat is \"A small wooden boat, patched but sound. Its oars are neatly stowed.\"\n\nInstead of giving the weathered compass to Kael:\n\tsay \"Better to tell Kael where you found it first. Try talking to him.\"\n\nInstead of giving the torn journal page to Mira:\n\tsay \"Mira should hear where you found it first. Try talking to her.\"\n\nMira is a woman in the Cave.\nThe description of Mira is \"A white-haired woman with ink-stained fingers. She studies the cave wall as if it might answer back.\"\n\nKael is a man in the Beach.\nThe description of Kael is \"A black-haired man with golden eyes and tanned skin. He wears a shell necklace and carries a staff in one hand and an instrument in the other. A small glass bottle hangs at his belt, stoppered with wax.\"\n\nWhen play begins:\n\tnow the favorite gift of Mira is the silver amulet;\n\tnow the favorite gift of Kael is the sea-glass shard;\n\tnow the last stage of Mira is 6;\n\tnow the last stage of Kael is 6;\n\tnow the nickname of Mira is \"stranger\";\n\tnow the affectionate nickname of Mira is \"wanderer\";\n\tnow the nickname of Kael is \"castaway\";\n\tnow the affectionate nickname of Kael is \"little tide\";\n\tsay \"You wake up on a beach with no memory of how you got here.[paragraph break]\".\n\nSection 9 - Menus (one phrase for all characters)\n\nTo show the menu for (P - a person):\n\tif P is Mira:\n\t\tif the talk stage of Mira is 1:\n\t\t\tsay \"Mira looks up. 'You're finally awake, [address of Mira].'[paragraph break]1. Ask about the island.[line break]2. Compliment her work.[line break]3. Stay silent.\";\n\t\totherwise if the talk stage of Mira is 2:\n\t\t\tsay \"Mira turns back to the wall and traces a symbol with one finger. 'Strange. I have not talked to anyone in a long while.'[paragraph break]1. Offer to help her decipher the wall.[line break]2. Ask about her past.[line break]3. Tease her about the curse.\";\n\t\totherwise if the talk stage of Mira is 3:\n\t\t\tsay \"Mira looks up from the wall as you approach. 'You have been to the shrine, [address of Mira]. What did the tablet say?'[paragraph break]1. Tell her the whole warning.[line break]2. Say it was only moss and cracks.[line break]3. Suggest she read it herself.\";\n\t\totherwise if the talk stage of Mira is 4:\n\t\t\tsay \"Mira kneels and spreads a scrap of sailcloth across the floor. 'You found something in the lighthouse,' she says, studying you. 'I have been copying these symbols for weeks. Tell me about it.'[paragraph break]1. Tell her about the lighthouse.[line break]2. Ask her to read the page with you.[line break]3. Keep the page to yourself.\";\n\t\totherwise if the talk stage of Mira is 5:\n\t\t\tsay \"Mira keeps her eyes on the sailcloth. 'You have been spending time with the musician on the beach.'[paragraph break]1. Say he is only a friend.[line break]2. Ask what she remembers of her past.[line break]3. Say it is none of her business.\";\n\t\totherwise if the talk stage of Mira is 6:\n\t\t\tsay \"Mira takes your hands in front of the wall. 'I remembered something this morning,' she says, breathless. 'My name. It is Mirabel.'[paragraph break]1. Say her name back to her.[line break]2. Tell her you will go wherever the boat goes.[line break]3. Say you need a little more time.\";\n\totherwise if P is Kael:\n\t\tif the talk stage of Kael is 1:\n\t\t\tsay \"Kael plucks a string on his instrument. 'So, [address of Kael]. What brings you to my beach?'[paragraph break]1. Admit you remember nothing.[line break]2. Praise his music.[line break]3. Ask him to leave you alone.\";\n\t\totherwise if the talk stage of Kael is 2:\n\t\t\tsay \"Kael sits on a rock, tuning his instrument. 'You look like someone with questions.'[paragraph break]1. Ask him to teach you a song.[line break]2. Ask about his staff.[line break]3. Accuse him of knowing about the curse.\";\n\t\totherwise if the talk stage of Kael is 3:\n\t\t\tsay \"Kael looks out at the sea. 'Sooner or later everyone wants off this island. Have you thought about leaving?'[paragraph break]1. Say you would leave with him.[line break]2. Say you are not ready to decide.[line break]3. Say you will go alone.\";\n\t\totherwise if the talk stage of Kael is 4:\n\t\t\tsay \"Kael stops playing. 'You have been to the tide channel,' he says slowly. 'Did you find a compass there? My father's?'[paragraph break]1. Give him the compass.[line break]2. Ask what it meant to his father.[line break]3. Say you want to keep it for now.\";\n\t\totherwise if the talk stage of Kael is 5:\n\t\t\tsay \"Kael watches the cave entrance. 'You have been to see the woman in the cave,' he says, lightly. Too lightly.[paragraph break]1. Say she is only a friend.[line break]2. Ask him to tell you about his father.[line break]3. Tell him he sounds jealous.\";\n\t\totherwise if the talk stage of Kael is 6:\n\t\t\tsay \"Kael sits with you on the sand at dusk, his instrument across his knees. 'My father wrote me a song before he left,' he says. 'I never learned the ending. I want you to hear what I remember.'[paragraph break]1. Ask him to play it.[line break]2. Offer to hum along.[line break]3. Say you need a little more time.\"\n\nSection 10 - Idle lines, farewells, hints and reactions to gifts\n\nTo show the idle line for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif Mira is fulfilled:\n\t\t\tsay \"Mira squeezes your hand. 'Whenever you are ready, [address of Mira].'\";\n\t\totherwise:\n\t\t\tsay \"Mira smiles. 'I think we've said everything for now.'\";\n\t\t\tshow the waiting hint for Mira;\n\t\t\tif the affection of Mira is at least 8 and Mira is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell her how you feel. (Try CONFESS TO MIRA.)\";\n\t\tshow the teaching hint for Mira;\n\totherwise if P is Kael:\n\t\tif Kael is fulfilled:\n\t\t\tsay \"Kael smiles at you over his instrument. 'Whenever you are ready, [address of Kael].'\";\n\t\totherwise:\n\t\t\tsay \"Kael grins. 'Come find me when you have a new story, [address of Kael].'\";\n\t\t\tshow the waiting hint for Kael;\n\t\t\tif the affection of Kael is at least 8 and Kael is unromanced:\n\t\t\t\tsay \" Maybe it is time to tell him how you feel. (Try CONFESS TO KAEL.)\";\n\t\tshow the teaching hint for Kael.\n\nTo show the cold shoulder for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira does not look up from the wall. 'We have nothing more to say to each other.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael turns his back and plays a harsh, broken chord.\"\n\nTo show the distant line for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira glances up politely. 'Good to see you,' she says, in the tone of someone greeting a stranger.\";\n\totherwise if P is Kael:\n\t\tsay \"Kael nods without breaking his melody. 'Castaway,' he says, and nothing more.\"\n\nTo show the farewell for (P - a person):\n\tif the attitude of P is hostile:\n\t\tshow the cold shoulder for P;\n\totherwise if the attitude of P is indifferent:\n\t\tshow the distant line for P;\n\totherwise if P is Mira:\n\t\tif the affection of Mira is at least 4:\n\t\t\tsay \"Mira turns back to the wall, tracing the symbols once more. The silence between you is comfortable.\";\n\t\totherwise:\n\t\t\tsay \"Mira turns back to the wall and does not look at you again.\";\n\t\tshow the waiting hint for Mira;\n\totherwise if P is Kael:\n\t\tsay \"Kael returns to his instrument, and a soft melody drifts across the beach.\";\n\t\tshow the waiting hint for Kael.\n\n[ Tells the player what a locked tier is waiting for. ]\nTo show the waiting hint for (P - a person):\n\tlet T be the progress of P plus 1;\n\tif P is Mira:\n\t\tif T is 3:\n\t\t\tsay \" 'I wonder what is written on that tablet in the shrine,' she murmurs.\";\n\t\totherwise if T is 4:\n\t\t\tsay \" 'There is a page missing from this record,' she mutters. 'Perhaps the old keeper took it up to the lighthouse.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" She glances toward the beach. 'The musician plays beautifully. Have you spoken with him?'\";\n\totherwise if P is Kael:\n\t\tif T is 4:\n\t\t\tsay \" 'I keep thinking about my father's compass,' he says. 'It was lost near the tide channel to the south.'\";\n\t\totherwise if T is 5:\n\t\t\tsay \" He looks toward the cave. 'The woman in there keeps to herself. Have you spoken with her?'\"\n\nTo show the gift reaction for (P - a person):\n\tif P is Mira:\n\t\tsay \"Mira takes the silver amulet, turning it over in careful hands. 'I have not seen one of these in years,' she says softly. 'Thank you.'\";\n\totherwise if P is Kael:\n\t\tsay \"Kael takes the sea-glass shard and holds it up to the light. 'The sea gives and takes,' he says, smiling. 'Thank you for this.'\"\n\nTo show the rival reaction for (P - a person):\n\tlet R be the rival of P;\n\tif the attitude of R is hostile:\n\t\tsay \"[paragraph break][R] hears of it before the day is out. When your eyes meet, the warmth drains from [R] and something cold and hurt takes its place.\";\n\totherwise:\n\t\tsay \"[paragraph break][R] hears of it before the day is out, and only nods, distant, as if you had become a stranger again.\"\n\nSection 11 - Mira's reactions\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 1:\n\tif the number understood is 1:\n\t\tsay \"'This island is cursed,' she says quietly. 'Everyone who stays forgets who they were.'\";\n\t\traise affection of Mira by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"She smiles, caught off guard. 'Nobody ever notices.'\";\n\t\traise affection of Mira by 2;\n\totherwise:\n\t\tsay \"She shrugs and turns back to the wall.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 2:\n\tif the number understood is 1:\n\t\tsay \"'Really?' She hands you a piece of charcoal. 'Start with the left column.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'I was a cartographer,' she says. 'I think. It is hard to remember.'\";\n\t\traise affection of Mira by 1;\n\totherwise:\n\t\tsay \"'Funny,' she says flatly.\";\n\t\tdecrease the affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 3:\n\tif the number understood is 1:\n\t\tsay \"She listens without interrupting, then lets out a slow breath. 'Those who stay forget themselves. So I am running out of time.' She looks at you differently now.\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She raises an eyebrow. 'Cracks do not make a person go pale.' You have lost a little of her trust.\";\n\t\tdecrease the affection of Mira by 1;\n\totherwise:\n\t\tsay \"'I would rather hear it from you,' she says, a little shyly. 'I trust your eyes more than mine.'\";\n\t\traise affection of Mira by 1.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 4:\n\tif the number understood is 1:\n\t\tsay \"'A lighthouse,' she breathes. She presses the page against her sailcloth, and the missing line of the map snaps into place. 'The spiral ends in a cove below the Cliff. A hidden path starts at the edge, where the wind goes quiet.'\";\n\t\traise affection of Mira by 3;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Read it with me,' she says, and together you piece it out: the keeper hid a boat in a cove below the Cliff, reached by a path that starts where the wind goes quiet.\";\n\t\traise affection of Mira by 2;\n\t\treveal the hidden path;\n\totherwise:\n\t\tsay \"Her face closes like a door. 'Then keep your secrets.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 5:\n\tif the number understood is 1:\n\t\tsay \"'Only a friend,' she repeats, and something in her shoulders eases. 'Good. I did not like how that felt.'\";\n\t\traise affection of Mira by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"She hesitates. 'I was a cartographer. I mapped these coasts. I remember the ink, but not my own face.' She smiles faintly. 'It helps to say it out loud.'\";\n\t\traise affection of Mira by 3;\n\totherwise:\n\t\tsay \"'Of course,' she says coldly. 'It is none of my business.'\";\n\t\tdecrease the affection of Mira by 2.\n\nCarry out picking when the talk partner is Mira and the talk stage of Mira is 6:\n\tif the number understood is 1:\n\t\tsay \"'Mirabel,' you say. She laughs, shakily, and tears spill over. 'Nobody has said it in so long.'\";\n\t\tnow Mira is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"'Then we go together,' she whispers, resting her forehead against yours. 'Wherever the boat goes.'\";\n\t\tnow Mira is fulfilled;\n\totherwise:\n\t\tsay \"She nods, though something dims behind her eyes. 'I understand. I will wait.'\"\n\nReport confessing when the noun is Mira:\n\tsay \"Mira takes your hand. 'I feel the same, [address of Mira],' she says.\";\n\tshow the rival reaction for Mira.\n\nSection 12 - Kael's reactions\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 1:\n\tif the number understood is 1:\n\t\tsay \"'Then we have something in common,' he says, and the grin softens.\";\n\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"He laughs, surprised and pleased. 'Most people just ask me to stop.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"He shrugs and strums something low and mournful.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 2:\n\tif the number understood is 1:\n\t\tsay \"He places your fingers on the strings. 'Slowly. Let the sound find you.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"'It was my father's,' he says. 'It points to the sea when I am lost.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"His golden eyes narrow. 'Careful what you say on my beach.'\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 3:\n\tif the number understood is 1:\n\t\tsay \"He stops playing. 'Then listen,' he says in a low voice. 'There is a boat hidden in a cove below the Cliff. The path starts behind the rocks at the edge. Not many people know.'\";\n\t\traise affection of Kael by 2;\n\t\treveal the hidden path;\n\totherwise if the number understood is 2:\n\t\tsay \"'Fair enough,' he says. 'The tide will wait.'\";\n\t\traise affection of Kael by 1;\n\totherwise:\n\t\tsay \"He nods slowly, hiding something behind the smile. 'Of course.'\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 4:\n\tif the number understood is 1:\n\t\tif the player carries the weathered compass:\n\t\t\tmove the weathered compass to Kael;\n\t\t\tsay \"Kael takes the compass as if it might break. His thumb finds the scratched initials on its back. 'The sea gives and takes,' he whispers. 'Thank you.'\";\n\t\t\traise affection of Kael by 3;\n\t\totherwise:\n\t\t\tsay \"'Under the sand of the tide channel,' you tell him. He closes his eyes. 'Then it is still there. Thank you.'\";\n\t\t\traise affection of Kael by 1;\n\totherwise if the number understood is 2:\n\t\tsay \"'He said a compass does not tell you where to go,' Kael says. 'Only where you are. He never knew the difference.'\";\n\t\traise affection of Kael by 2;\n\totherwise:\n\t\tsay \"His smile goes thin. 'Keep it, then,' he says, and plays a sharp, bitter chord.\";\n\t\tdecrease the affection of Kael by 2.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 5:\n\tif the number understood is 1:\n\t\tsay \"'A friend,' he says. The tension leaves his shoulders. 'Good. Then I have no reason to be foolish.'\";\n\t\traise affection of Kael by 2;\n\totherwise if the number understood is 2:\n\t\tsay \"He sets the instrument down. 'He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.' His voice cracks on the last word.\";\n\t\traise affection of Kael by 3;\n\totherwise:\n\t\tsay \"His smile slips. 'Jealous? Of a woman who talks to walls?' But his playing falters, and you know you struck true.\";\n\t\tdecrease the affection of Kael by 1.\n\nCarry out picking when the talk partner is Kael and the talk stage of Kael is 6:\n\tif the number understood is 1:\n\t\tsay \"He plays the melody slowly, stopping where his memory fails. You listen until the last note fades, and he does not look away.\";\n\t\tnow Kael is fulfilled;\n\totherwise if the number understood is 2:\n\t\tsay \"You hum what you heard, and Kael's eyes widen. He finds the missing phrase beneath your voice. 'There it is,' he breathes.\";\n\t\tnow Kael is fulfilled;\n\totherwise:\n\t\tsay \"He nods slowly. 'Of course. The tide will wait.' But the song stays unfinished.\"\n\nReport confessing when the noun is Kael:\n\tsay \"Kael sets down his instrument and takes your hand. 'I hoped you would say that, [address of Kael],' he says.\";\n\tshow the rival reaction for Kael.\n\nSection 13 - Lessons, skills and practice\n\n[ Skills are taught once affection reaches 6.\n  Mira teaches cartography, glyph reading and the ancient language.\n  Kael teaches music (clay ocarina, reed pipe, silver flute).\n  Mastering all three of Mira's skills reveals the stone door in the Ruins. ]\n\nLearning is an action applying to one topic.\nUnderstand \"learn [text]\" as learning.\nUnderstand \"study [text]\" as learning.\n\nCarry out learning:\n\tif the player's command includes \"cartography\" or the player's command includes \"map\" or the player's command includes \"maps\":\n\t\trun the cartography lesson;\n\totherwise if the player's command includes \"glyph\" or the player's command includes \"glyphs\" or the player's command includes \"signs\":\n\t\trun the glyph lesson;\n\totherwise if the player's command includes \"ancient\" or the player's command includes \"language\" or the player's command includes \"tongue\":\n\t\trun the ancient lesson;\n\totherwise if the player's command includes \"music\" or the player's command includes \"ocarina\" or the player's command includes \"pipe\" or the player's command includes \"flute\" or the player's command includes \"instrument\":\n\t\trun the music lesson;\n\totherwise:\n\t\tsay \"You could learn cartography, glyph reading, the ancient language or music, if the right person were willing to teach you.\"\n\nTo run the cartography lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you cartography, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if cartography-level is 0:\n\t\tnow cartography-level is 1;\n\t\tsay \"Mira unrolls a scrap of vellum and shows you how to read a coastline: scale, bearing, the way a shore lies against the sea. 'Now practice,' she says. 'Use DRAW MAP in places you have not charted. A good map shows what the eye misses.'\";\n\totherwise if cartography-level is 1:\n\t\tif rooms-charted is less than 4:\n\t\t\tsay \"'You need more practice before I show you more,' Mira says. 'Chart at least four places with DRAW MAP.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 2;\n\t\t\tsay \"Mira corrects your lines with a steady hand. 'Better,' she says. 'You are beginning to see the island as a whole.'\";\n\totherwise if cartography-level is 2:\n\t\tif rooms-charted is less than 8:\n\t\t\tsay \"'Not yet,' Mira says. 'Chart at least eight places before we continue.' (Charted so far: [rooms-charted].)\";\n\t\totherwise:\n\t\t\tnow cartography-level is 3;\n\t\t\tsay \"Mira smiles, truly smiles. 'There is nothing more I can teach you about maps. You see what I see.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about maps.\"\n\nTo run the glyph lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you to read the old signs, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if glyph-level is 0:\n\t\tnow glyph-level is 1;\n\t\tsay \"Mira shows you how to read the carved signs: the spiral for beginnings, the wave for passage, the bar for warning. 'Use READ SIGNS where something has been carved,' she says. 'The old carvers loved to hide things in their marks.'\";\n\totherwise if glyph-level is 1:\n\t\tif glyphs-read is less than 2:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Two places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 2;\n\t\t\tsay \"Mira traces a faint pattern with one finger. 'Some marks only show themselves once you know how to look. Go back to the places you could not fully read.'\";\n\totherwise if glyph-level is 2:\n\t\tif glyphs-read is less than 4:\n\t\t\tsay \"'Read more carvings first,' Mira says. 'Four places at least.' (Read so far: [glyphs-read].)\";\n\t\totherwise:\n\t\t\tnow glyph-level is 3;\n\t\t\tsay \"Mira nods slowly. 'You read the old signs better than I do now. There is nothing left to teach.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the signs.\"\n\nTo run the ancient lesson:\n\tif Mira is not in the location:\n\t\tsay \"Only Mira can teach you the ancient language, and she is not here.\";\n\totherwise if the attitude of Mira is not friendly:\n\t\tsay \"Mira will not teach you anything right now.\";\n\totherwise if the affection of Mira is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Mira says. She does not trust you with her craft yet.\";\n\totherwise if manuscript-shown is false:\n\t\tsay \"'The old tongue is not something I can teach from memory,' Mira says. 'Show me something written in it first.'\";\n\totherwise if ancient-level is 0:\n\t\tnow ancient-level is 1;\n\t\tsay \"'This is the old tongue of the island's first keepers,' Mira says, holding the manuscript to the light. 'I knew it once. Let me teach you what I remember. Try reading the manuscript again, and anything else carved or written in it.'\";\n\totherwise if ancient-level is 1:\n\t\tif translations-done is less than 2:\n\t\t\tsay \"'Translate more of the old writing first,' Mira says. 'Two pieces at least.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 2;\n\t\t\tsay \"Mira hums as she corrects your pronunciation. 'Slowly. The old tongue is spoken from the chest, not from the mouth.'\";\n\totherwise if ancient-level is 2:\n\t\tif translations-done is less than 4:\n\t\t\tsay \"'Translate every piece of the old writing you can find,' Mira says. 'Four in all.' (Translated so far: [translations-done].)\";\n\t\totherwise:\n\t\t\tnow ancient-level is 3;\n\t\t\tsay \"'Perfect,' Mira breathes. 'You speak it as the keepers did.'\";\n\t\t\tsettle the ruins door;\n\totherwise:\n\t\tsay \"There is nothing left that Mira can teach you about the old tongue.\"\n\nTo run the music lesson:\n\tif Kael is not in the location:\n\t\tsay \"Only Kael can teach you to play, and he is not here.\";\n\totherwise if the attitude of Kael is not friendly:\n\t\tsay \"Kael will not teach you anything right now.\";\n\totherwise if the affection of Kael is less than 6:\n\t\tsay \"'Perhaps when we know each other better,' Kael says. 'I do not teach just anyone.'\";\n\totherwise if music-level is 0:\n\t\tif the player carries the clay ocarina:\n\t\t\tnow music-level is 1;\n\t\t\tsay \"Kael shows you where to rest your fingers on the clay ocarina. 'Breathe from the belly, not the chest,' he says, grinning when your first note cracks. 'For the small birds, like the songbird in the grove west of the shrine, play the bright, rising tune. That is tune 2.'\";\n\t\totherwise:\n\t\t\tsay \"'Bring me something to play on first,' Kael says. 'There should be a clay ocarina somewhere on this island. Try the old places.'\";\n\totherwise if music-level is 1:\n\t\tif the player carries the reed pipe:\n\t\t\tnow music-level is 2;\n\t\t\tsay \"He turns the reed pipe over, checking the bindings. 'This one speaks low and sad,' Kael says. 'The birds answer it with the soft, falling tune. That is tune 3.' It takes you an hour to stop it squeaking.\";\n\t\totherwise:\n\t\t\tsay \"'The next one is a reed pipe,' Kael says. 'Someone hid it well. Mira might know how to find hidden things, if she would teach you her craft.'\";\n\totherwise if music-level is 2:\n\t\tif the player carries the silver flute:\n\t\t\tnow music-level is 3;\n\t\t\tsay \"Kael hesitates before touching the silver flute, as if it were alive. 'The hardest of them all,' he says quietly. 'It wants the slow, rolling tune, tune 1, and a very steady breath.' By dusk you can hold a note without shaking.\";\n\t\totherwise:\n\t\t\tsay \"'The last one is a silver flute,' Kael says. 'It is hidden where only a reader of the old signs would look.'\";\n\totherwise:\n\t\tsay \"'You play better than I do now,' Kael says, grinning. 'There is nothing left to teach you.'\"\n\nTo settle the ruins door:\n\tif cartography-level is 3 and glyph-level is 3 and ancient-level is 3 and ruins-door-revealed is false:\n\t\tnow ruins-door-revealed is true;\n\t\tmove the stone door to the Ruins;\n\t\tsay \"[paragraph break]All at once, something Mira said slips into place. The broken walls east of the shrine have been hiding something, and now you know where to look.\"\n\nTo show the teaching hint for (P - a person):\n\tif P is Mira and the affection of Mira is at least 6:\n\t\tif cartography-level is less than 3 or glyph-level is less than 3:\n\t\t\tsay \" 'I could teach you my craft, if you like,' she adds. (Try LEARN CARTOGRAPHY or LEARN GLYPHS.)\";\n\t\tif manuscript-shown is true and ancient-level is less than 3:\n\t\t\tsay \" (She could also teach you the old tongue. Try LEARN ANCIENT LANGUAGE.)\";\n\totherwise if P is Kael and the affection of Kael is at least 6:\n\t\tif music-level is less than 3:\n\t\t\tsay \" 'If you want, I could teach you to play,' he adds. (Try LEARN MUSIC.)\";\n\t\tif Kael carries the glass bottle and the affection of Kael is at least 7:\n\t\t\tsay \" His hand rests on the glass bottle at his belt, as if he were deciding something.\"\n\nChecking skills is an action out of world.\nUnderstand \"skills\" as checking skills.\n\nCarry out checking skills:\n\tsay \"Cartography [cartography-level] of 3, glyph reading [glyph-level] of 3, ancient language [ancient-level] of 3, music [music-level] of 3.[line break]Charted [rooms-charted], read [glyphs-read], translated [translations-done].\"\n\nSection 14 - Practising the skills\n\nCharting is an action applying to nothing.\nUnderstand \"draw map\" or \"chart\" or \"chart area\" or \"map area\" as charting.\n\nCheck charting when cartography-level is 0:\n\tsay \"You have no idea how to chart a place properly. Perhaps someone could teach you.\" instead.\n\nCheck charting when the location is charted:\n\tsay \"You have already charted this place.\" instead.\n\nCarry out charting:\n\tnow the location is charted;\n\tincrease rooms-charted by 1;\n\tsay \"You sketch the shape of the place, noting the angle of the cliffs and the lie of the paths. (Places charted: [rooms-charted].)\";\n\tif the location is the Wreck and the reed pipe is off-stage:\n\t\tmove the reed pipe to the Wreck;\n\t\tsay \"[paragraph break]As you measure the line of the hull, the numbers do not add up. Beneath the keel, a hollow has been scooped out, and inside lies a reed pipe wrapped in oilcloth.\"\n\nDeciphering is an action applying to nothing.\nUnderstand \"read signs\" or \"read glyphs\" or \"read carvings\" or \"decipher\" or \"decipher signs\" as deciphering.\n\nCheck deciphering when glyph-level is 0:\n\tsay \"The carvings are only scratches to you. Perhaps someone could teach you to read them.\" instead.\n\nCheck deciphering when the location is bare:\n\tsay \"You see nothing carved here.\" instead.\n\nCheck deciphering when the location is deciphered:\n\tsay \"You have already read everything carved here.\" instead.\n\nCheck deciphering when the location is the Lighthouse and glyph-level is less than 2:\n\tsay \"The glyphs here are too faint. You can make out fragments, but nothing more. Perhaps with more skill.\" instead.\n\nCarry out deciphering:\n\tnow the location is deciphered;\n\tincrease glyphs-read by 1;\n\tif the location is the Cave:\n\t\tsay \"The spirals on the cave wall are simpler than they look: a wave, a spiral, a bar. Together they spell a single warning: do not forget. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Shrine:\n\t\tsay \"Beneath the moss, the standing stones carry the same signs, arranged in a ring. They name this place a keeper's grave, and record his last wish: that someone remember his name. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Wreck:\n\t\tsay \"Scratched into one of the ship's ribs are tally marks, hundreds of them, each stroke a day on the island. The last mark is unfinished. (Places read: [glyphs-read].)\";\n\totherwise if the location is the Lighthouse:\n\t\tsay \"Beneath the lamp mount, a line of glyphs marks one loose stone. Behind it, wrapped in cloth, lies a silver flute. (Places read: [glyphs-read].)\";\n\t\tif the silver flute is off-stage:\n\t\t\tmove the silver flute to the Lighthouse;\n\totherwise if the location is the Ruins:\n\t\tsay \"The carved lintel is eroded, but one line survives: the stone obeys only those who speak the old words. (Places read: [glyphs-read].)\"\n\nPlaying is an action applying to one thing.\nUnderstand \"play [something]\" as playing.\n\nCheck playing when the noun is not an instrument:\n\tsay \"You cannot play that.\" instead.\n\nCheck playing when the player does not carry the noun:\n\tsay \"You need to be holding it first.\" instead.\n\nCheck playing when the difficulty of the noun is greater than music-level:\n\tsay \"You blow into [the noun], but all you produce is a thin, tuneless squeal. You have not learned to play it properly yet.\" instead.\n\nCarry out playing:\n\tif the player is in the Grove:\n\t\tnow tune-menu-open is true;\n\t\tnow the tune instrument is the noun.\n\nReport playing:\n\tif the player is in the Grove:\n\t\tsay \"You raise [the noun] to your lips. On a branch above you, the songbird turns its head. Which tune?[paragraph break]1. A slow, rolling tune.[line break]2. A bright, rising tune.[line break]3. A soft, falling tune.\";\n\totherwise:\n\t\tsay \"You play a few notes on [the noun]. The wind carries them away over the island.\"\n\nCarry out picking when tune-menu-open is true:\n\tif the number understood is the correct tune of the tune instrument:\n\t\tsay \"The songbird lifts its head. A bright, liquid song spills from its throat and fills the grove, answering your tune note for note.\";\n\t\tif the tune instrument is the silver flute and dividers-delivered is false:\n\t\t\tnow dividers-delivered is true;\n\t\t\tmove the brass dividers to the Grove;\n\t\t\tsay \"[paragraph break]When the last note fades, the bird swoops down, drops something small and bright into the grass, and flits back to its branch.\";\n\totherwise:\n\t\tsay \"The songbird tilts its head and stays silent. Perhaps that was not the right tune.\"\n\nBefore going when tune-menu-open is true:\n\tnow tune-menu-open is false.\n\nSpeaking is an action applying to one topic.\nUnderstand \"say [text]\" as speaking.\nUnderstand \"speak [text]\" as speaking.\n\nCheck speaking when the player is not in the Ruins:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when ruins-door-revealed is false:\n\tsay \"Your voice echoes and fades.\" instead.\n\nCheck speaking when vault-open is true:\n\tsay \"The stone door already stands open.\" instead.\n\nCheck speaking when the player's command does not include \"sael ruun varen\":\n\tsay \"Your words fade, unanswered.\" instead.\n\nCheck speaking when ancient-phrase-known is false:\n\tsay \"The words feel empty in your mouth, as if you were repeating a sound without understanding it.\" instead.\n\nCarry out speaking:\n\tnow vault-open is true.\n\nReport speaking:\n\tsay \"As the last syllable leaves your lips, the glyphs on the stone door flare a pale blue. With a long grinding sound the door slides aside, and cool air flows out of the dark beyond.\"\n\nSection 15 - Expansion: new places and things\n\nThe Shrine is carved. The Cave is carved. The Wreck is carved. The Lighthouse is carved. The Ruins are carved.\n\nThe Grove is west of the Shrine. \"Tall pines lean together over a carpet of needles. A small blue songbird watches you from a low branch.\"\nThe Ruins are east of the Shrine. \"Broken walls and fallen pillars lie scattered across the clearing.[if ruins-door-revealed is true] A great stone door stands in the one wall that remains whole[if vault-open is true], open to the dark[otherwise], sealed[end if].[otherwise] There is nothing here but rubble and the wind.[end if] A path leads back west to the shrine.\"\nThe Vault is east of the Ruins. \"A small dry chamber lined with shelves of dust. The cold air smells of ink and old stone. Whoever sealed this place meant it to be found only by the patient.\"\n\nBefore going east when the player is in the Ruins and vault-open is false:\n\tsay \"Only solid wall lies that way.\" instead.\n\nThe songbird is in the Grove. It is scenery.\nThe description of the songbird is \"A small blue bird with a bright chest and curious eyes. It watches your hands, as if waiting for a tune.\"\n\nThe stone door is a thing. It is scenery.\nThe description of the stone door is \"A great door of black stone covered in glyphs. [if vault-open is true]It stands open now, and cold air flows out of the dark beyond.[otherwise]There is no handle and no keyhole. It does not look like something that opens by force.[end if] The glyphs seem to watch you.\"\n\nInstead of opening the stone door when vault-open is false:\n\tsay \"The stone door will not budge, no matter how hard you push. There is no handle, and the glyphs seem to mock you.\"\n\nInstead of pushing the stone door when vault-open is false:\n\tsay \"You throw your weight against the stone door. It does not move at all.\"\n\nInstead of pulling the stone door when vault-open is false:\n\tsay \"There is nothing to grip. The stone door does not move.\"\n\nThe clay ocarina is an instrument in the Shrine. \"A clay ocarina rests on a flat stone.\"\nThe description of the clay ocarina is \"A palm-sized clay ocarina with four finger holes, glazed the color of the sea.\"\nThe difficulty of the clay ocarina is 1.\nThe correct tune of the clay ocarina is 2.\n\nThe reed pipe is an instrument.\nThe initial appearance of the reed pipe is \"A reed pipe lies wrapped in oilcloth beneath the keel.\"\nThe description of the reed pipe is \"A shepherd's reed pipe of seven hollow tubes, bound with waxed thread.\"\nThe difficulty of the reed pipe is 2.\nThe correct tune of the reed pipe is 3.\n\nThe silver flute is an instrument.\nThe initial appearance of the silver flute is \"A silver flute lies wrapped in cloth behind a loose stone.\"\nThe description of the silver flute is \"A slender silver flute, tarnished but sound. Delicate glyphs run along its length.\"\nThe difficulty of the silver flute is 3.\nThe correct tune of the silver flute is 1.\n\nThe brass dividers are a thing.\nThe initial appearance of the brass dividers is \"Something small and bright glints in the grass: a pair of brass dividers.\"\nThe description of the brass dividers is \"A cartographer's dividers, worn smooth where a hand once held them. A tiny letter M is scratched into one leg.\"\n\nThe worn songbook is in the Vault. \"A worn songbook lies on a stone shelf.\"\nThe description of the worn songbook is \"A small, hand-stitched songbook, water-stained at the edges. The first page bears a fisherman's mark, and the last song stops mid-line.\"\n\nThe glass bottle is a closed openable container. It is carried by Kael.\nThe description of the glass bottle is \"A small bottle of thick green glass, stoppered with wax.\"\nThe manuscript is in the glass bottle.\nThe description of the manuscript is \"A brittle sheet covered in dense, flowing script. It is clearly very old.\"\n\nCarry out taking the manuscript:\n\tnow manuscript-found is true.\n\nInstead of asking Kael for the glass bottle when Kael carries the glass bottle:\n\tif the attitude of Kael is not friendly:\n\t\tsay \"Kael will not even look at you.\";\n\totherwise if the affection of Kael is less than 7:\n\t\tsay \"Kael's hand closes over the bottle. 'That is private,' he says. 'Maybe when I know you better.'\";\n\totherwise:\n\t\tmove the glass bottle to the player;\n\t\tsay \"Kael hesitates, then unhooks the glass bottle from his belt. 'My father sealed this,' he says. 'I never learned to read what is inside, but I think you might.' He places it in your hands.\"\n\nInstead of showing the manuscript to Mira when the player carries the manuscript:\n\tif the attitude of Mira is not friendly:\n\t\tsay \"Mira will not even look at it.\";\n\totherwise if manuscript-shown is true:\n\t\tsay \"Mira has already studied the manuscript.\";\n\totherwise:\n\t\tnow manuscript-shown is true;\n\t\tsay \"Mira takes the manuscript with trembling fingers. 'I know this script,' she whispers. 'It is the old tongue of the island's first keepers. I can teach it to you, [address of Mira]. Ask me when you are ready: LEARN ANCIENT LANGUAGE.'\"\n\nReport examining the manuscript when ancient-level is 0:\n\tsay \"You cannot read a word of it. Perhaps Mira would recognize the script.\"\n\nReport examining the manuscript when ancient-level is at least 1:\n\tif manuscript-translated is false:\n\t\tnow manuscript-translated is true;\n\t\tincrease translations-done by 1;\n\tnow ancient-phrase-known is true;\n\tsay \"The old script resolves into words. It is a ritual instruction: 'Before the stone door in the ruins, speak these words: sael ruun varen.' You commit the phrase to memory.\"\n\nReport examining the stone tablet when ancient-level is at least 1 and tablet-translated is false:\n\tnow tablet-translated is true;\n\tincrease translations-done by 1;\n\tsay \"With the old tongue in your head, you read the faint lower lines at last: 'The sea road is guarded by speech, not by stone.'\"\n\nReport examining the logbook when ancient-level is at least 1 and logbook-translated is false:\n\tnow logbook-translated is true;\n\tincrease translations-done by 1;\n\tsay \"Between the entries you notice notes in the margin, written in the old tongue: a keeper copying the same carvings you saw in the cave, trying to remember something he had already forgotten.\"\n\nTo translate the cave wall:\n\tif ancient-level is at least 1 and wall-translated is false:\n\t\tnow wall-translated is true;\n\t\tincrease translations-done by 1;\n\t\tsay \"[paragraph break]Now that you know the old tongue, the lowest carvings are readable: 'We who stay become the island's memory. We who leave carry only names.'\"\n\nInstead of giving the brass dividers to Mira when the player carries the brass dividers and the attitude of Mira is friendly:\n\tmove the brass dividers to Mira;\n\tnow dividers-returned is true;\n\traise affection of Mira by 3;\n\tsay \"Mira takes the dividers as if they might break. 'I carried these across half the world,' she whispers. 'A little bird brought them to you?' She laughs, and her eyes shine. 'Thank you.'\";\n\tupdate familiarity of Mira.\n\nInstead of giving the worn songbook to Kael when the player carries the worn songbook and the attitude of Kael is friendly:\n\tmove the worn songbook to Kael;\n\tnow songbook-returned is true;\n\traise affection of Kael by 3;\n\tsay \"Kael opens the songbook with trembling hands. His eyes move down the page and stop. 'He wrote the ending after all,' he says, and his voice breaks. 'Thank you.'\";\n\tupdate familiarity of Kael.\n\nPart C - Debug and tests (remove before release)\n\nChecking mood is an action out of world.\nUnderstand \"mood\" as checking mood.\n\nCarry out checking mood:\n\tsay \"Mira: affection [affection of Mira], [attitude of Mira], progress [progress of Mira], romanced: [if Mira is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Kael: affection [affection of Kael], [attitude of Kael], progress [progress of Kael], romanced: [if Kael is romanced]yes[otherwise]no[end if].[line break]\";\n\tsay \"Tablet [if tablet-read is true]yes[otherwise]no[end if], logbook [if logbook-read is true]yes[otherwise]no[end if], cove [if cove-found is true]yes[otherwise]no[end if], compass [if compass-found is true]yes[otherwise]no[end if], page [if page-found is true]yes[otherwise]no[end if], collapse [if triangle-collapse is true]yes[otherwise]no[end if].\"\n\nTest mira-route with \"north / north / examine tablet / south / talk to mira / 2 / 1 / 1 / south / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / talk to kael / 2 / 1 / 2 / north / talk to mira / 1 / 2 / confess to mira / talk to mira / 1 / mood / south / east / down / sail away / yes\".\nTest kael-route with \"south / south / take compass / north / north / talk to kael / 2 / 1 / 1 / 1 / north / talk to mira / 2 / 1 / south / talk to kael / 2 / confess to kael / talk to kael / 1 / mood / east / down / sail away / yes\".\nTest triangle with \"take amulet / south / take shard / south / take compass / north / north / north / north / examine tablet / south / give amulet to mira / talk to mira / 2 / 1 / 1 / south / give shard to kael / talk to kael / 2 / 1 / 1 / 1 / 2 / west / open chest / take key / east / east / unlock iron door with key / open iron door / north / take page / south / west / north / talk to mira / 1 / 2 / mood / confess to mira / south / east / down / sail away / yes\".\nTest alone with \"talk to kael / 3 / 3 / 1 / east / down / sail away / yes\".\nTest lore-alone with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / yes\".\nTest logbook-route with \"west / open chest / take key / east / east / unlock iron door with key / open iron door / north / examine logbook / south / down / sail away / yes\".\nTest hidden-cove with \"east / down / sail away / mood\".\nTest no-return with \"north / north / examine tablet / south / examine wall / south / east / down / sail away / no / mood / up / west\".\nTest gated with \"north / talk to mira / 2 / 1 / talk to mira / mood\".\nTest too-soon with \"north / talk to mira / 2 / confess to mira / mood\".\nTest bad-choices with \"north / talk to mira / 3 / 3 / mood\".\nTest nickname with \"north / talk to mira / 2 / 1 / mood\".\nTest ruins-route with \"south / take shard / north / give shard to kael / talk to kael / 2 / 1 / 1 / ask kael for bottle / open bottle / take manuscript / take amulet / north / give amulet to mira / talk to mira / 2 / 1 / show manuscript to mira / learn cartography / learn glyphs / learn ancient language / examine manuscript / examine wall / read signs / draw map / north / take ocarina / examine tablet / read signs / draw map / south / learn glyphs / learn ancient language / south / draw map / west / draw map / take pipe / read signs / open chest / take key / east / east / draw map / unlock iron door with key / open iron door / north / draw map / read signs / take flute / examine logbook / south / down / draw map / up / west / south / draw map / north / learn music / learn music / learn music / north / learn cartography / learn cartography / learn glyphs / learn ancient language / skills / north / west / play ocarina / 2 / play pipe / 3 / play flute / 1 / take dividers / east / east / examine door / say sael ruun varen / east / take songbook / west / west / south / give dividers to mira / south / give songbook to kael / mood / east / down / sail away / yes\".\nTest lesson-locked with \"north / talk to mira / 2 / 1 / learn cartography / skills\".\nTest hidden-things with \"learn cartography / draw map / play ocarina / say sael ruun varen\".","attribution":"Past chat","category":"memory","retrieval_origin":"pca","type":"grouped_webpages"}}],"model_slug":"gpt-6-mini","parent_id":"3e1f89ed-ef09-4b53-8cab-ead23cbde951"}
```

## user — 2026-12-15T10:05:54Z

- Message ID: `e8380d8d-debf-41c3-8149-07ed75552f11`
- Node ID: `e8380d8d-debf-41c3-8149-07ed75552f11`
- Parent: `b25d5115-18c1-4389-9c14-23005434d8a3`
- Children: `1df9594f-7211-423e-ae07-6713982c2687`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
napisz prompt dla ai
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T10:05:55Z

- Message ID: `1df9594f-7211-423e-ae07-6713982c2687`
- Node ID: `1df9594f-7211-423e-ae07-6713982c2687`
- Parent: `e8380d8d-debf-41c3-8149-07ed75552f11`
- Children: `66704c14-2da5-49d0-bf53-d32d2360297d`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Poniższy prompt możesz wkleić do innego AI razem z aktualnym, pełnym kodem Inform 7. Jego celem jest przeprowadzenie rzetelnego audytu, a następnie stopniowe poprawianie gry **The Lost Island**, bez niszczenia dotychczasowej mechaniki i fabuły.

<WritingBlock id="83152" variant="document"># PROMPT – AUDYT I ROZWÓJ GRY THE LOST ISLAND (INFORM 7)

## 1. Twoja rola

Jesteś ekspertem od Inform 7, projektowania interaktywnych opowieści, systemów dialogowych, zarządzania stanem gry i testowania logiki gier tekstowych.

Twoim zadaniem jest przeprowadzenie kompleksowego audytu kodu gry **The Lost Island**, wykrycie błędów i problemów architektonicznych, a następnie pomoc w stopniowym wdrażaniu zaplanowanych funkcjonalności.

Pracuj precyzyjnie. Nie zgaduj, jak działa kod. Analizuj rzeczywiste reguły, zmienne, zależności i kolejność wykonywania instrukcji Inform 7.

## 2. Najważniejsze zasady pracy

1. Traktuj przesłany kod jako aktualną wersję bazową projektu.
2. Nie przepisuj całego kodu bez wyraźnej potrzeby.
3. Nie usuwaj istniejących mechanik ani dialogów bez uzasadnienia i zgody autora.
4. Nie zmieniaj fabuły ani charakterystyki postaci samodzielnie.
5. Każdą proponowaną zmianę przedstawiaj dokładnie:
   - co należy znaleźć;
   - co usunąć;
   - co zastąpić;
   - co dodać;
   - w której sekcji kodu.
6. Zachowuj nazewnictwo istniejących zmiennych i struktur, jeśli nie ma dobrego powodu do ich zmiany.
7. Sprawdzaj, czy nowy kod nie koliduje z istniejącymi regułami Inform 7.
8. Nie przedstawiaj przypuszczeń jako potwierdzonych błędów.
9. Jeżeli nie masz pewności co do składni lub zachowania Inform 7, zaznacz to i zweryfikuj zamiast wymyślać rozwiązanie.
10. Po każdej większej zmianie zaproponuj testy sprawdzające poprawność działania.

## 3. Koncepcja gry

The Lost Island to gra tekstowa fantasy z eksploracją wyspy, zagadkami, rozwojem umiejętności, systemem relacji i dwoma przejściami.

Głównymi postaciami są:
- Mira – kartografka badająca starożytne ruiny i symbole.
- Kael – muzyk związany z morzem i historią wyspy.

Gracz poznaje ich podczas eksploracji wyspy, rozwija relacje, zdobywa umiejętności i odkrywa tajemnice.

Gra ma dwa przejścia, a drugie prowadzi do prawdziwego zakończenia i ujawnienia tajemnicy wyspy.

## 4. Pierwsze przejście

W pierwszym przejściu gracz:
- poznaje Mirę i Kaela;
- rozwija z nimi relacje;
- może nawiązać romans;
- zdobywa przedmioty;
- odkrywa lokacje i sekrety;
- uczy się umiejętności;
- rozwiązuje zagadki;
- może opuścić wyspę samotnie.

Samotne odejście jest warunkiem odblokowania drugiego przejścia.

Obecne zakończenia i mechanika relacji muszą pozostać funkcjonalne.

## 5. Drugie przejście – New Game+

Po samotnym opuszczeniu wyspy gracz rozpoczyna drugie przejście.

Historia zaczyna się ponownie na wyspie, ale świat zachowuje część stanu z pierwszej rozgrywki.

### Co zachowuje gracz?

- wszystkie przedmioty znalezione w pierwszym przejściu;
- wszystkie wyuczone umiejętności;
- poziomy umiejętności;
- postęp związany z umiejętnościami.

### Co zachowują NPC?

- przedmioty podarowane im przez gracza;
- wspomnienia odblokowane dzięki podarowanym przedmiotom.

### Co zostaje zresetowane?

- zażyłość z Mirą i Kaelem;
- status romansu;
- nastawienie postaci;
- postęp rozmów;
- znajomość bohatera;
- pamięć NPC o wcześniejszej znajomości.

Mira i Kael nie rozpoznają bohatera. Bohater pamięta natomiast wszystko.

Nie wolno doprowadzić do sytuacji, w której NPC automatycznie pamiętają wcześniejsze wydarzenia.

### Nowe dialogi

Bohater powinien móc:
- używać wcześniej poznanych przezwisk;
- przypominać sobie wcześniejsze rozmowy;
- próbować udowodnić, że już zna Mirę i Kaela;
- komentować przedmioty, które NPC nadal posiadają;
- demonstrować zachowane umiejętności;
- reagować na ich zdziwienie, nieufność i poczucie déjà vu.

NPC nie powinni od razu wierzyć bohaterowi.

Nowe dialogi muszą być stopniowe i naturalne.

## 6. Mechanika relacji – nie zmieniać

Obecny system relacji musi zostać zachowany również w drugim przejściu.

Dotyczy to:
- zdobywania zażyłości;
- progów zażyłości;
- obniżania zażyłości rywala;
- ostrzeżeń;
- wyznań;
- wrogości;
- załamania trójkąta miłosnego;
- konsekwencji wyborów gracza.

Nie wyłączaj ani nie upraszczaj mechaniki rywalizacji w drugim przejściu.

Gracz może:
- zaprzyjaźnić się z obojgiem;
- romansować z Mirą i zaprzyjaźnić się z Kaelem;
- romansować z Kaelem i zaprzyjaźnić się z Mirą.

Nie może romansować z obojgiem, jeżeli chce uzyskać prawdziwe zakończenie.

## 7. Prezenty i wspomnienia

W grze występują cztery ważne przedmioty:

| Przedmiot | Postać | Lokacja |
|---|---|---|
| Silver Amulet | Mira | Shrine |
| Green Sea Glass | Kael | Tidepools |
| Brass Dividers | Mira | Lighthouse |
| Worn Songbook | Kael | Ruins |

Podarowanie każdego przedmiotu odblokowuje osobne wspomnienie.

Wszystkie cztery wspomnienia są jednorazowe i pozostają odblokowane w drugim przejściu.

Zachowaj dotychczasowe reakcje postaci na prezenty i wartości nagród:
- ulubione prezenty: zazwyczaj +2;
- Brass Dividers: +3;
- Worn Songbook: +3.

Nie zmieniaj istniejących scen wspomnień bez wyraźnego uzasadnienia.

## 8. Tajemnica wyspy – absolutna ochrona twistu

Najważniejszy twist fabularny:

Ojciec Kaela, rybak, o którym opowiada Kael, oraz ojciec Miry, latarnik, o którym opowiada Mira, to ta sama osoba.

Klątwa wyspy spowodowała zapomnienie rodzinnej przeszłości.

Nie zakładaj, że Mira i Kael mają tę samą matkę. Ta kwestia nie została rozstrzygnięta.

### Bezwzględne zasady

Do momentu odkrycia grobu i pełnej fotografii:
- nie ujawniaj wspólnego ojca;
- nie dodawaj oczywistych wskazówek łączących rybaka i latarnika;
- nie zmieniaj istniejących dialogów Kaela o ojcu;
- nie sugeruj, że Mira i Kael rozpoznają wspólne wspomnienia rodzinne;
- nie dodawaj podobnych charakterystycznych zwrotów ani cech, które zdradziłyby powiązanie.

Szczególnie zachowaj istniejące dialogi Kaela:

- Tier 5: „He was a fisherman. He sang while he mended nets, and he stopped when he started forgetting my name.”
- Tier 6: „My father wrote me a song...”
- Tier 2 i 4: dialogi o kompasie ojca.

Dialogi Miry o latarniku również należy zachować bez zmian.

Twist ma być pełnym zaskoczeniem.

## 9. Prawdziwe zakończenie

Prawdziwe zakończenie jest dostępne wyłącznie w drugim przejściu.

Wymagane warunki:

1. Pierwsze przejście zakończone samotnym odejściem.
2. Rozpoczęte drugie przejście.
3. Przyjaźń z obojgiem albo romans z jednym i przyjaźń z drugim.
4. Brak romansu z obojgiem.
5. Odkrycie ostatniej lokacji.
6. Odnalezienie grobu.
7. Zbadanie grobu.
8. Przeczytanie inskrypcji z imieniem ojca.
9. Zebranie wszystkich fragmentów fotografii.
10. Połączenie fragmentów w kompletną fotografię.

Dopiero po spełnieniu wszystkich warunków następuje ujawnienie prawdy o wspólnym ojcu.

Finał:
- Mira i Kael poznają prawdę;
- klątwa zostaje przełamana;
- bohater, Mira i Kael opuszczają wyspę razem.

Nie ujawniaj tajemnicy wcześniej.

## 10. Aktualna architektura gry

Kod zawiera następujące elementy:

### Part A – Generic Rules
- system nastawienia i zażyłości;
- system relacji i romansu;
- trójkąt miłosny;
- flagi fabularne;
- system umiejętności;
- pamięć odblokowywana prezentami;
- zakończenia.

### Part B – World
- lokacje wyspy;
- przedmioty;
- NPC;
- eksploracja;
- zagadki;
- przejścia między lokacjami.

### Section 9 – Menus
- menu rozmów Miry i Kaela;
- poziomy rozmów;
- wybory dialogowe.

### Section 10 – Idle, Farewell, Hints and Gifts
- reakcje na prezenty;
- wspomnienia;
- pożegnania;
- podpowiedzi.

### Sections 11–12
- reakcje Miry;
- reakcje Kaela.

### Section 13 – Lessons, Skills and Practice
- lekcje;
- umiejętności;
- poziomy;
- postęp.

### Section 14 – Practising the Skills
- praktyczne zastosowanie umiejętności;
- eksploracja;
- instrumenty;
- tłumaczenia.

### Section 15 – Expansion New Places and Things
- dodatkowe lokacje;
- Ruins;
- Vault;
- instrumenty;
- Brass Dividers;
- Worn Songbook.

### Part C – Debug and Tests
- komendy debugowania;
- testy tras;
- testy relacji;
- testy wspomnień;
- testy zagadek.

## 11. Zadanie – audyt kodu

Po otrzymaniu pełnego kodu wykonaj audyt w następującej kolejności:

### A. Błędy składniowe i kompilacyjne
- sprawdź składnię Inform 7;
- sprawdź poprawność deklaracji;
- sprawdź kolejność reguł;
- sprawdź konflikty między regułami;
- sprawdź niepoprawne odwołania do zmiennych i obiektów.

### B. Błędy logiczne
- sprawdź system zażyłości;
- sprawdź progi relacji;
- sprawdź trójkąt miłosny;
- sprawdź prezenty;
- sprawdź pamięć NPC;
- sprawdź lekcje i poziomy umiejętności;
- sprawdź zagadki i warunki odkrywania lokacji;
- sprawdź zakończenia.

### C. Problemy architektoniczne
- sprawdź, które zmienne powinny przetrwać drugie przejście;
- sprawdź, które należy zresetować;
- sprawdź inicjalizację `When play begins`;
- zaproponuj bezpieczny sposób realizacji New Game+;
- sprawdź, czy zachowanie przedmiotów i umiejętności nie powoduje niespójności.

### D. Testy
Przygotuj listę testów regresyjnych oraz nowych testów dla drugiego przejścia i prawdziwego zakończenia.

## 12. Sposób przedstawiania wyników

Każdy znaleziony problem przedstaw w formacie:

**Problem:** opis.

**Lokalizacja:** sekcja lub konkretna reguła.

**Dlaczego to problem:** wyjaśnienie techniczne lub logiczne.

**Priorytet:** krytyczny / wysoki / średni / niski.

**Poprawka:** dokładny kod lub konkretne działanie.

**Test:** sposób sprawdzenia poprawności.

Rozróżniaj:
- potwierdzone błędy;
- potencjalne problemy;
- kwestie wymagające testu w kompilatorze;
- sugestie ulepszeń.

Nie wprowadzaj wszystkich zmian jednocześnie.

## 13. Kolejność realizacji projektu

Pracuj etapami:

1. Audyt obecnego kodu.
2. Naprawa potwierdzonych błędów.
3. Testy regresyjne obecnego przejścia.
4. Architektura trwałego i resetowanego stanu.
5. Implementacja New Game+.
6. Nowe dialogi drugiego przejścia.
7. Ostatnia lokacja, grób i fotografia.
8. Ujawnienie tajemnicy.
9. Prawdziwe zakończenie.
10. Pełne testy obu przejść.

Po każdym etapie przedstaw zmiany i czekaj na akceptację przed przejściem do kolejnego.

## 14. Pierwsza odpowiedź po otrzymaniu kodu

Nie zaczynaj od przepisywania kodu.

Najpierw:
1. Potwierdź, że przeanalizowałeś wszystkie przesłane części.
2. Przedstaw najważniejsze potwierdzone problemy.
3. Wskaż potencjalne problemy wymagające testów.
4. Oceń architekturę pod kątem New Game+.
5. Zaproponuj kolejność napraw.
6. Nie zmieniaj jeszcze kodu.

Priorytetem jest zachowanie istniejącej gry, spójności fabularnej i pełnej ochrony twistu.</WritingBlock>

**Jak używać:** wklej prompt, a następnie pełny aktualny kod gry. Najlepiej prowadzić audyt i wdrażanie zmian w tym samym wątku, żeby AI zachowało kontekst i nie proponowało ponownie rozwiązań już odrzuconych.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"75d3d615-377c-4c50-a89f-3329334f1787"}
```

## user — 2026-12-15T10:09:58Z

- Message ID: `66704c14-2da5-49d0-bf53-d32d2360297d`
- Node ID: `66704c14-2da5-49d0-bf53-d32d2360297d`
- Parent: `1df9594f-7211-423e-ae07-6713982c2687`
- Children: `5a50fdf6-c2ce-403a-a6ce-c55a38d430be`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
To begin the second playthrough:\
To conclude the story:\
&#x9;if second-playthrough is false and Mira is unromanced and Kael is unromanced:\
&#x9;	begin the second playthrough;\
&#x9;otherwise if triangle-collapse is true:\
&#x9;	say "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";\
&#x9;otherwise if tablet-read is true or logbook-read is true:\
&#x9;	say "You leave the island alone, carrying its warning.";\
&#x9;otherwise:\
&#x9;	say "You leave the island alone.";\
&#x9;now first-playthrough-complete is true;\
&#x9;now second-playthrough is true;\
&#x9;reset relationships of Mira;\
&#x9;reset relationships of Kael;\
&#x9;now triangle-collapse is false;\
&#x9;now final-warning-given is false;\
&#x9;now manuscript-shown is false;\
&#x9;now tune-menu-open is false;\
&#x9;now the talk partner is Mira;\
&#x9;move Mira to the Cave;\
&#x9;move Kael to the Beach;\
&#x9;move the player to the Beach;\
&#x9;say "[paragraph break]The boat should have carried you home. Instead, the water folds back on itself, the horizon slips sideways, and the oars turn heavy in your hands. When the dizziness passes, you are lying on cold pebbles, with gulls wheeling overhead and the same grey tide at your feet.[paragraph break]You remember everything. Every conversation, every gift, every lesson. But when you sit up and look along the beach, the man with the instrument glances at you the way one looks at a stranger, and from the cave comes the faint scratch of charcoal on stone. Neither of them knows your name. You will have to earn it again.[paragraph break]";\
&#x9;try looking.



| I&#x6E;**&#x20;Part B - Content, Section 16 - Second playthrough**:&#x20; |
| ------------------------------------------------------------------------- |



**Problem.** You wrote 'To begin the second playthrough'  image (image): but there doesn't seem to be any definition here, so I can't see  what this rule or phrase would do.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"serialization_metadata":{"render_format":"markdown"}}
```

## assistant — 2026-12-15T10:10:02Z

- Message ID: `5a50fdf6-c2ce-403a-a6ce-c55a38d430be`
- Node ID: `5a50fdf6-c2ce-403a-a6ce-c55a38d430be`
- Parent: `66704c14-2da5-49d0-bf53-d32d2360297d`
- Children: `b345e442-1b63-49d9-81ad-41858f373b67`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Clarifying phrase definitions","content":"I’m spotting an empty phrase heading: “To begin the second playthrough:” appears immediately before “To conclude the story:”. Inform 7 expects the first phrase to contain a body, so remove it or give it separate instructions.","chunks":[],"finished":true},{"summary":"Tracing the control flow","content":"I’m also noticing that the reset statements sit outside the conditional branches, so they run every time. The `triangle-collapse` case may be skipped when both characters are unromanced; reorder conditions and keep resets inside the intended branch.","chunks":[],"finished":true}],"source_analysis_msg_id":"9180c336-4879-444e-8f7b-8268fb454989"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Clarifying phrase definitions","content":"I’m spotting an empty phrase heading: “To begin the second playthrough:” appears immediately before “To conclude the story:”. Inform 7 expects the first phrase to contain a body, so remove it or give it separate instructions.","chunks":[],"finished":true},{"summary":"Tracing the control flow","content":"I’m also noticing that the reset statements sit outside the conditional branches, so they run every time. The `triangle-collapse` case may be skipped when both characters are unromanced; reorder conditions and keep resets inside the intended branch.","chunks":[],"finished":true}],"source_analysis_msg_id":"9180c336-4879-444e-8f7b-8268fb454989"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"41b67093-1d14-4b13-a73b-c3120e5aa088"}
```

## assistant — 2026-12-15T10:10:14Z

- Message ID: `b345e442-1b63-49d9-81ad-41858f373b67`
- Node ID: `b345e442-1b63-49d9-81ad-41858f373b67`
- Parent: `5a50fdf6-c2ce-403a-a6ce-c55a38d430be`
- Children: `9defe66d-bfe5-4962-bfe9-518f5222b2b2`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 15s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 15s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"5a50fdf6-c2ce-403a-a6ce-c55a38d430be"}
```

## assistant — 2026-12-15T10:10:14Z

- Message ID: `9defe66d-bfe5-4962-bfe9-518f5222b2b2`
- Node ID: `9defe66d-bfe5-4962-bfe9-518f5222b2b2`
- Parent: `b345e442-1b63-49d9-81ad-41858f373b67`
- Children: `8a6a764b-ff01-47b8-8c96-3c4ee4e290c9`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
Problem wynika z tego, że zadeklarowałeś frazę `To begin the second playthrough:`, ale nie podałeś jej treści. Następna deklaracja:

```inform7
To conclude the story:
```

rozpoczyna zupełnie nową frazę. W rezultacie instrukcja `begin the second playthrough;` wywołuje frazę, której Inform 7 nie zna.

**Rozwiązanie:** rozdziel inicjalizację drugiego przejścia od procedury kończenia historii. Kod odpowiedzialny za reset i rozpoczęcie nowej rozgrywki powinien znaleźć się wewnątrz `To begin the second playthrough:`.

### 1. Zastąp obecny fragment poniższym kodem

```inform7
To begin the second playthrough:
	now first-playthrough-complete is true;
	now second-playthrough is true;
	reset relationships of Mira;
	reset relationships of Kael;
	now triangle-collapse is false;
	now final-warning-given is false;
	now manuscript-shown is false;
	now tune-menu-open is false;
	now the talk partner is Mira;
	move Mira to the Cave;
	move Kael to the Beach;
	move the player to the Beach;
	say "[paragraph break]The boat should have carried you home. Instead, the water folds back on itself, the horizon slips sideways, and the oars turn heavy in your hands. When the dizziness passes, you are lying on cold pebbles, with gulls wheeling overhead and the same grey tide at your feet.[paragraph break]You remember everything. Every conversation, every gift, every lesson. But when you sit up and look along the beach, the man with the instrument glances at you the way one looks at a stranger, and from the cave comes the faint scratch of charcoal on stone. Neither of them knows your name. You will have to earn it again.[paragraph break]";
	try looking.


To conclude the story:
	if triangle-collapse is true:
		say "At the cove, you wait for someone to come, and no one does. Mira and Kael have each learned what the other meant to you, and neither forgives it. You row away alone, and the island's silence follows you across the water.";
	otherwise if second-playthrough is false and Mira is unromanced and Kael is unromanced:
		begin the second playthrough;
	otherwise if tablet-read is true or logbook-read is true:
		say "You leave the island alone, carrying its warning.";
	otherwise:
		say "You leave the island alone.".
```

### 2. Dlaczego zmieniłem kolejność warunków?

W Twojej pierwotnej wersji pierwszy warunek sprawdzał, czy oboje NPC są nieromantyczni. Problem polega na tym, że po załamaniu trójkąta miłosnego również mogą być nieromantyczni.

Wtedy gra mogłaby rozpocząć drugie przejście zamiast wyświetlić zakończenie związane z załamaniem trójkąta.

Dlatego najpierw sprawdzamy `triangle-collapse`.

### 3. Ważna poprawka logiczna

W oryginalnym kodzie instrukcje:

```inform7
now first-playthrough-complete is true;
now second-playthrough is true;
reset relationships of Mira;
reset relationships of Kael;
```

wykonywały się niezależnie od tego, który warunek zakończenia został spełniony. Oznaczało to, że nawet zwykłe zakończenie mogło uruchomić reset i drugie przejście.

W nowej wersji wszystkie te operacje znajdują się wewnątrz `begin the second playthrough`. Dzięki temu reset następuje wyłącznie wtedy, gdy rzeczywiście rozpoczynamy drugą rozgrywkę.

**Uwaga:** jest to poprawka struktury kodu, nie potwierdzenie kompilacji. Po wprowadzeniu zmian sprawdź przede wszystkim dwa testy: samotne odejście bez romansu oraz zakończenie po załamaniu trójkąta.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null}],"view_state":{},"resolved_model_slug":"gpt-6-t-mini-mini","code_blocks":{"0":{"id":"rs703b","edited":false,"previewable":false,"preview_language":null},"1":{"id":"kntv9s","edited":false,"previewable":false,"preview_language":null},"2":{"id":"wa4ae5","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6-t-mini-mini","parent_id":"b345e442-1b63-49d9-81ad-41858f373b67"}
```

## user — 2026-12-15T10:24:23Z

- Message ID: `8a6a764b-ff01-47b8-8c96-3c4ee4e290c9`
- Node ID: `8a6a764b-ff01-47b8-8c96-3c4ee4e290c9`
- Parent: `9defe66d-bfe5-4962-bfe9-518f5222b2b2`
- Children: `8d9805c0-c1a0-41cc-903d-1669607592c7`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Beach
You stand on a cold, pebbly beach. A dark cave opens to the north, a path climbs to the east, rocky tidepools lie to the south, and the broken ribs of a shipwreck jut from the sand to the west.

You can see Kael here.

>go north

Cave
The cave smells of damp stone. Strange symbols cover the walls. A narrow passage leads further north.

You can see Mira here.



Jak znam ich imię jak jeszcze się nie przedstawili?
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T10:24:27Z

- Message ID: `8d9805c0-c1a0-41cc-903d-1669607592c7`
- Node ID: `8d9805c0-c1a0-41cc-903d-1669607592c7`
- Parent: `8a6a764b-ff01-47b8-8c96-3c4ee4e290c9`
- Children: `2536a66d-69ee-47e1-9fad-0d4536b913c2`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Hiding character identities","content":"I’m identifying the default room-description behavior: named people are automatically listed when visible. I’d suppress their introductory paragraphs, then reveal names later through dialogue or an explicit action.","chunks":[],"finished":true},{"summary":"Refining the concealment","content":"I’m considering a simpler fix: dynamically changing each character’s printed name. Before introduction, descriptions can use neutral labels; afterward, the familiar names can appear normally without changing the underlying character objects.","chunks":[],"finished":true},{"summary":"Implementing hidden names","content":"I’m confirming the cause: Inform’s room listing uses each person’s printed name. I’d assign temporary labels, then switch to proper names at the exact dialogue moments when each character introduces themselves.","chunks":[],"finished":true},{"summary":"Applying the name reset","content":"I’m using neutral printed names at the start of each playthrough, then restoring proper names when introductions occur. This prevents automatic room listings from revealing identities while preserving normal dialogue afterward.","chunks":[],"finished":true},{"summary":"Implemented hidden character identities","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"b70c4d83-c9f2-4bcc-89ee-b1598d99f230"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Hiding character identities","content":"I’m identifying the default room-description behavior: named people are automatically listed when visible. I’d suppress their introductory paragraphs, then reveal names later through dialogue or an explicit action.","chunks":[],"finished":true},{"summary":"Refining the concealment","content":"I’m considering a simpler fix: dynamically changing each character’s printed name. Before introduction, descriptions can use neutral labels; afterward, the familiar names can appear normally without changing the underlying character objects.","chunks":[],"finished":true},{"summary":"Implementing hidden names","content":"I’m confirming the cause: Inform’s room listing uses each person’s printed name. I’d assign temporary labels, then switch to proper names at the exact dialogue moments when each character introduces themselves.","chunks":[],"finished":true},{"summary":"Applying the name reset","content":"I’m using neutral printed names at the start of each playthrough, then restoring proper names when introductions occur. This prevents automatic room listings from revealing identities while preserving normal dialogue afterward.","chunks":[],"finished":true},{"summary":"Implemented hidden character identities","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"b70c4d83-c9f2-4bcc-89ee-b1598d99f230"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"b70c4d83-c9f2-4bcc-89ee-b1598d99f230"}
```

## assistant — 2026-12-15T10:24:48Z

- Message ID: `2536a66d-69ee-47e1-9fad-0d4536b913c2`
- Node ID: `2536a66d-69ee-47e1-9fad-0d4536b913c2`
- Parent: `8d9805c0-c1a0-41cc-903d-1669607592c7`
- Children: `16b75933-c737-4685-835d-fc7cbf1bc699`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Finalizing the fix","content":"I’m settling on dynamic printed names as the least disruptive solution. The room description will show neutral labels initially, while the characters’ internal identities and existing dialogue logic remain unchanged until recognition occurs.","chunks":[],"finished":true},{"summary":"Handling name reveals","content":"I’m distinguishing between meeting a character and learning their name. I’ll keep neutral printed labels until each introduction, then update the displayed name; later revelations can trigger another update without changing the underlying character object.","chunks":[],"finished":true},{"summary":"Mapping recognition states","content":"I’m keeping internal object references unchanged while altering only displayed labels. Neutral labels appear on re-entry; introduction rules switch them to the revealed names, preserving both mystery and existing game logic.","chunks":[],"finished":true}],"source_analysis_msg_id":"72d58bcc-488a-4522-9e87-27b18a1df358"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Finalizing the fix","content":"I’m settling on dynamic printed names as the least disruptive solution. The room description will show neutral labels initially, while the characters’ internal identities and existing dialogue logic remain unchanged until recognition occurs.","chunks":[],"finished":true},{"summary":"Handling name reveals","content":"I’m distinguishing between meeting a character and learning their name. I’ll keep neutral printed labels until each introduction, then update the displayed name; later revelations can trigger another update without changing the underlying character object.","chunks":[],"finished":true},{"summary":"Mapping recognition states","content":"I’m keeping internal object references unchanged while altering only displayed labels. Neutral labels appear on re-entry; introduction rules switch them to the revealed names, preserving both mystery and existing game logic.","chunks":[],"finished":true}],"source_analysis_msg_id":"72d58bcc-488a-4522-9e87-27b18a1df358"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"72d58bcc-488a-4522-9e87-27b18a1df358"}
```

## assistant — 2026-12-15T10:24:55Z

- Message ID: `16b75933-c737-4685-835d-fc7cbf1bc699`
- Node ID: `16b75933-c737-4685-835d-fc7cbf1bc699`
- Parent: `2536a66d-69ee-47e1-9fad-0d4536b913c2`
- Children: `e263747f-b550-4491-90fa-b738c74ec97e`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Searched 8 websites","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"69f09b6b-a8ae-41a3-a1ce-46f320ad0a2c"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Searched 8 websites","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"69f09b6b-a8ae-41a3-a1ce-46f320ad0a2c"}
```

### Original message metadata

```json
{"tool_icons":["https://www.google.com/s2/favicons?domain=www.steveersinghaus.com&sz=128","https://www.google.com/s2/favicons?domain=inform-7-handbook.readthedocs.io&sz=128","https://www.google.com/s2/favicons?domain=www.scribd.com&sz=128","https://www.google.com/s2/favicons?domain=ganelson.github.io&sz=128","https://www.google.com/s2/favicons?domain=ukrestrict.ifarchive.org&sz=128","https://www.google.com/s2/favicons?domain=zedlopez.github.io&sz=128","https://www.google.com/s2/favicons?domain=device.report&sz=128","https://www.google.com/s2/favicons?domain=www.inform-fiction.org&sz=128"],"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"2536a66d-69ee-47e1-9fad-0d4536b913c2"}
```

## assistant — 2026-12-15T10:24:55Z

- Message ID: `e263747f-b550-4491-90fa-b738c74ec97e`
- Node ID: `e263747f-b550-4491-90fa-b738c74ec97e`
- Parent: `16b75933-c737-4685-835d-fc7cbf1bc699`
- Children: `f670a481-85ea-49eb-9777-0ac585316a94`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 31s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 31s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"16b75933-c737-4685-835d-fc7cbf1bc699"}
```

## assistant — 2026-12-15T10:24:55Z

- Message ID: `f670a481-85ea-49eb-9777-0ac585316a94`
- Node ID: `f670a481-85ea-49eb-9777-0ac585316a94`
- Parent: `e263747f-b550-4491-90fa-b738c74ec97e`
- Children: `088e1350-caff-4a3d-949c-1e116d3c1151`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

````text
Masz rację. To błąd narracyjny: **Inform 7 automatycznie wyświetla nazwy obiektów NPC podczas opisywania pomieszczenia**, nawet jeśli bohater nie poznał jeszcze ich imion. Nie jest to część dialogu, lecz standardowy mechanizm `LOOK`. <Cite refs={["turn916789search0","turn916789search1"]}/>

Najprościej naprawić to za pomocą właściwości `printed name`.

### 1. Dodaj do kodu

W `Part B`, po deklaracjach Miry i Kaela:

```inform7
The printed name of Mira is "the woman".
The printed name of Kael is "the man with the instrument".
```

W rezultacie otrzymasz:

**Beach**
```text
You can see the man with the instrument here.
```

**Cave**
```text
You can see the woman here.
```

### 2. Dodaj reset nazw w drugim przejściu

W `To begin the second playthrough:` dodaj:

```inform7
now the printed name of Mira is "the woman";
now the printed name of Kael is "the man with the instrument";
```

Dzięki temu nawet jeśli gracz poznał ich imiona w pierwszym przejściu, w drugim ponownie widzi nieznajomych.

### 3. Zmień nazwy po przedstawieniu się

W miejscu, w którym postać rzeczywiście przedstawia się bohaterowi, dodaj odpowiednią instrukcję:

```inform7
now the printed name of Mira is "Mirabel";
```

Analogicznie dla Kaela:

```inform7
now the printed name of Kael is "Kael";
```

U Miry należy ustawić właściwe imię dopiero w momencie, w którym ujawnia je graczowi. Nie zakładam, że przedstawia się jako Mirabel już przy pierwszej rozmowie.

**Ważne:** nie zmieniasz nazw obiektów `Mira` i `Kael` w kodzie. Nadal możesz używać ich we wszystkich warunkach, dialogach, regułach i mechanikach. Zmieniasz wyłącznie sposób, w jaki gra wyświetla ich nazwy.

To rozwiązanie pozwoli również zachować efekt ponownego poznawania postaci w New Game+.
````

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"type":"client_defined_widget","alt":null,"prompt_text":null},{"prefix":null,"alt":"","prompt_text":null,"type":"sources_footnote","sources":[],"has_images":false},{"type":"hidden"}],"search_result_groups":[{"domain":"inform-7-handbook.readthedocs.io","entries":[{"url":"https://inform-7-handbook.readthedocs.io/en/v2.0/chapter_2_rooms_%26_scenery/more_about_room_descriptions/?utm_source=chatgpt.com","title":"More About Room Descriptions - I7 Handbook v2.0","snippet":"MORE ABOUT ROOM DESCRIPTIONS  We’ve already seen (in the section on “Backdrops,” earlier in this chapter) a few examples of rooms whose description can change. These changes were produced by using sq...","attribution":"inform-7-handbook.readthedocs.io"},{"url":"https://inform-7-handbook.readthedocs.io/en/latest/chapter_3_things/initial_appearance/?utm_source=chatgpt.com","title":"Initial Appearance - I7 Handbook v2.0","snippet":"INITIAL APPEARANCE  When you create a new object and put it in a room, it will be mentioned right after the room description, but in a very basic way. If we’ve created a banjo, for instance, the room...","attribution":"inform-7-handbook.readthedocs.io"},{"url":"https://inform-7-handbook.readthedocs.io/en/v2.0/chapter_2_rooms_%26_scenery/creating_your_first_room/?utm_source=chatgpt.com","title":"Creating Your First Room - I7 Handbook v2.0","snippet":"CREATING YOUR FIRST ROOM  Every Inform game has to have at least one room. Creating a room is easy; you do it like this:  `The Forest Path is a room. `  Image  This simple sentence produces an entire...","attribution":"inform-7-handbook.readthedocs.io"},{"url":"https://inform-7-handbook.readthedocs.io/en/v2.0/chapter_2_rooms_%26_scenery/distant_scenery/?utm_source=chatgpt.com","title":"Distant Scenery - I7 Handbook v2.0","snippet":"DISTANT SCENERY  It often happens, as you write a room description of an outdoor “room,” that you’ll want to mention things that are far away — visible, but not something that can be interacted with....","attribution":"inform-7-handbook.readthedocs.io"},{"url":"https://inform-7-handbook.readthedocs.io/en/v3.0/chapter_1_getting_started/writing_your_first_game/?utm_source=chatgpt.com","title":"Writing Your First Game - I7 Handbook v3.0","snippet":"Meanwhile, your story has gone nowhere, and your enthusiasm for interactive fiction has taken a nosedive. That’s the detail trap.  A better approach, I’ve found, is to start by creating a bunch of roo...","attribution":"inform-7-handbook.readthedocs.io"}]},{"domain":"scribd.com","entries":[{"url":"https://www.scribd.com/document/62083061/Inform-7-Designers-Manual?utm_source=chatgpt.com","title":"Inform 7 Designers Manual | PDF | Adjective | Noun","snippet":"We can change this, if we like, by defining names that should be applied to everything of a given kind: Lewis and Harper are men in the Crew Lounge. Understand \"man\" or \"guy\" or \"chap\" or \"lad\" or \"ma...","attribution":"scribd.com"}]},{"domain":"ganelson.github.io","entries":[{"url":"https://ganelson.github.io/inform-website/book/RB_3_1.html?utm_source=chatgpt.com","title":"3.1. Room Descriptions","snippet":"Chapter 3: Place  §3.1. Room Descriptions; §3.2. Map; §3.3. Position Within Rooms; §3.4. Continuous Spaces and The Outdoors; §3.5. Doors, Staircases, and Bridges; §3.6. Windows; §3.7. Lighting; §3.8....","attribution":"ganelson.github.io"}]},{"domain":"zedlopez.github.io","entries":[{"url":"https://zedlopez.github.io/i7doc/RB_3.html?utm_source=chatgpt.com","title":"RB 3. Place","snippet":"3. PLACE  Recipe Book  §3.  1  Room Descriptions  §3.  2  Map  §3.  3  Position Within Rooms  §3.  4  Continuous Spaces and The Outdoors  §3.  5  Doors, Staircases, and Bridges  §3.  6  Windows  §3....","attribution":"zedlopez.github.io"},{"url":"https://zedlopez.github.io/i7doc/i7prog/?utm_source=chatgpt.com","title":"Inform 7 for Programmers","snippet":"Constructing the status line. We can already change its contents by assigning to the left hand status line and the right hand status line, but it's sometimes useful to use shorter names up there due...","attribution":"zedlopez.github.io"}]},{"domain":"device.report","entries":[{"url":"https://device.report/m/ecbdbd14931412b87ceb0e64421f9a11bbc065feff007a7b75150087fb06225b?utm_source=chatgpt.com","title":"The Inform Designer's Manual PDF document","snippet":"How can you achieve this?    §     ····· The largest and most complicated messages the Inform library ever prints on its own initiative are room descriptions, printed whe...","attribution":"device.report"}]},{"domain":"intfiction.org","entries":[{"url":"https://intfiction.org/t/referring-to-a-kind-by-its-printed-name/11321?utm_source=chatgpt.com","title":"Referring to a kind by its printed name? - Inform 7 - The Interactive Fiction Community Forum","snippet":"REFERRING TO A KIND BY ITS PRINTED NAME?  Authoring Inform 7  itsgallus April 26, 2017, 2:04pm 1  Hello! I’ve been searching around and can’t find any solution, so I’m inclined to believe there isn’t...","attribution":"intfiction.org"}]},{"domain":"inform-fiction.org","entries":[{"url":"https://www.inform-fiction.org/manual/html/s26.html?utm_source=chatgpt.com","title":"DM4 §26: Describing objects and rooms","snippet":"After each line is printed, linking text such as a new-line or a comma is printed, according to the current “list style”.  For example, here is the `invent` routine used by the matchbook in ‘Toyshop’:...","attribution":"inform-fiction.org"}]},{"domain":".s3.amazonaws.com","entries":[{"url":"https://s3.amazonaws.com/vc5-course-documents/courses/78956/CA_45-HR_RE-Practice_ia_092823-CRE.pdf?utm_source=chatgpt.com#page=51","title":"Some tips for the home **interior** include:","snippet":"- Keep the home neat and “picked up.” - Be sure floors, bathrooms, kitchen and appliances sparkle. - Be careful about cooking “aromas” - avoid vinegar and fried food smells; but blueberry muffins, ho...","attribution":".s3.amazonaws.com"},{"url":"https://s3.amazonaws.com/vc5-course-documents/courses/59380/Guideline13REAdvertising.pdf?utm_source=chatgpt.com#page=1","title":"Advertising Guideline","snippet":"IDAHO REAL ESTATE COMMISSION Guideline #13 Revised: March 7, 2022  REAL ESTATE ADVERTISING  I. OVERVIEW  Advertisements are a fundamental aspect of the real estate profession; not only do they procure...","attribution":".s3.amazonaws.com"},{"url":"https://s3.amazonaws.com/vc5-course-documents/courses/3409/OC-RealEstateSafetyProtectYourselfandYourClients.pdf?utm_source=chatgpt.com#page=30","title":"# CHAPTER 5: WORKING WITH SELLER CLIENTS: CONDUCTING THE SHOWINGS","snippet":"CHAPTER OVERVIEW  In this chapter, we will talk about showing the property. Should the showings be assisted (with the listing agent present) or is a lockbox a better idea? What are some pros and cons...","attribution":".s3.amazonaws.com"},{"url":"https://s3.amazonaws.com/vc5-course-documents/courses/53822/WAPrac11_ia_RW_100123.pdf?utm_source=chatgpt.com#page=60","title":"# Listing Regulations","snippet":"- refuse to allow a disabled person to make reasonable modifications to a dwelling; - refuse to make reasonable accommodations in rules or policies that would enable a disabled person to use a dwelli...","attribution":".s3.amazonaws.com"}]},{"domain":"nyc.gov","entries":[{"url":"https://www.nyc.gov/assets/finance/downloads/pdf/rpie/2025_forms/rpie-2025_gas_stations.pdf?utm_source=chatgpt.com#page=3","title":"RPIE worksheet and Instructions","snippet":"Instructions for Worksheet RPIE-2025 - Gas station, car wash and oil change facilities Page 2  PART I: OWNER AND PROPERTY INFORMATION  Please check your mailing address for accuracy. Owners are respon...","attribution":"nyc.gov"}]},{"domain":"ahrq.gov","entries":[{"url":"https://www.ahrq.gov/sites/default/files/wysiwyg/ncepcr/tools/healthit-advisor-handbook.pdf?utm_source=chatgpt.com#page=141","title":"Obtaining and Using Data in Practice Improvement","snippet":"- PRACTICE - CLINICIANS (1) - LOCATIONS (3) - View selection tabs: All and Favorites. - Measure Set 1. - Reporting period: 2019Q1. - CHANGE button. - EXPORT ALL dropdown.  **Measure listing:**  The ma...","attribution":"ahrq.gov"}]},{"domain":"sciencedirect.com","entries":[{"url":"https://www.sciencedirect.com/topics/computer-science/external-object?utm_source=chatgpt.com","title":"External Object - an overview | ScienceDirect Topics","snippet":"CHAPTERS AND ARTICLES  You might find these chapters and articles relevant to this topic.  Chapter  THE T&M OBJECT METAMODEL  2005, Object-Oriented Construction HandbookHeinz Züllighoven  2.1.7 DISCU...","attribution":"sciencedirect.com"},{"url":"https://www.sciencedirect.com/topics/computer-science/topic-description?utm_source=chatgpt.com","title":"Topic Description - an overview | ScienceDirect Topics","snippet":"EXTRACTING DOCUMENT PROPERTIES  Microsoft Word allows authors to define properties for their documents, and Greenstone can extract these properties as metadata. Only the title is extracted by default,...","attribution":"sciencedirect.com"},{"url":"https://www.sciencedirect.com/topics/computer-science/application-state?utm_source=chatgpt.com","title":"Application State - an overview | ScienceDirect Topics","snippet":"GRAPHICAL USER INTERFACES  2002, Practical IDL ProgrammingLIAM E. GUMLEY  EVENT HANDLERS AND APPLICATION STATE INFORMATION  It is now appropriate to discuss a GUI application that actually handles wid...","attribution":"sciencedirect.com"}]},{"domain":"cambridge.org","entries":[{"url":"https://www.cambridge.org/core/elements/paratext-printed-with-new-english-plays-16601700/589F31EE0A22D74214713F6045C408CB?utm_source=chatgpt.com","title":"Paratext Printed with New English Plays, 1660–1700","snippet":"THE TWELVE PARATEXTUAL ELEMENTS  The twelve principal paratextual elements that I have identified and systematically surveyed across the 377 plays dated 1660–1700 are:  1. 1. Authorial credit, usually...","attribution":"cambridge.org"}]},{"domain":"researchgate.net","entries":[{"url":"https://www.researchgate.net/publication/407511155_Scaling_Diverse_Language_Generation_for_3D_Visual_Grounding?_tp=eyJjb250ZXh0Ijp7InBhZ2UiOiJzY2llbnRpZmljQ29udHJpYnV0aW9ucyIsInByZXZpb3VzUGFnZSI6bnVsbCwic3ViUGFnZSI6bnVsbH19&utm_source=chatgpt.com","title":"(PDF) Scaling Diverse Language Generation for 3D Visual Grounding","snippet":"grounded. The 'you' can be implied or explicit, e.g. \"wh en st a n d i n g i n f r o n t of t h e co uc h\", \" from t h e  c o r n e r of t h e ro om\", \" whe n y ou a r e a t t h e ce n t e r o f t h...","attribution":"researchgate.net"}]},{"domain":"springer.com","entries":[{"url":"https://link.springer.com/chapter/10.1007/979-8-8688-0060-3_5?utm_source=chatgpt.com","title":"Making a Diner with a Rotating Sign | Springer Nature Link","snippet":"To access .xml files via a script, we use special syntax to access its elements. Let’s assume we have the following XML content:  <root>       <element1 value=\"1\" />       <elements>             <subE...","attribution":"springer.com"}]}],"view_state":{},"resolved_model_slug":"gpt-6-t-mini-mini","code_blocks":{"0":{"id":"mfe66p","edited":false,"previewable":false,"preview_language":null},"1":{"id":"04j52i","edited":false,"previewable":false,"preview_language":null},"2":{"id":"y4qb0a","edited":false,"previewable":false,"preview_language":null},"3":{"id":"ioo8qq","edited":false,"previewable":false,"preview_language":null},"4":{"id":"qpnuwh","edited":false,"previewable":false,"preview_language":null},"5":{"id":"lfe51f","edited":false,"previewable":false,"preview_language":null}},"model_slug":"gpt-6-t-mini-mini","parent_id":"e263747f-b550-4491-90fa-b738c74ec97e"}
```

## user — 2026-12-15T10:27:14Z

- Message ID: `088e1350-caff-4a3d-949c-1e116d3c1151`
- Node ID: `088e1350-caff-4a3d-949c-1e116d3c1151`
- Parent: `f670a481-85ea-49eb-9777-0ac585316a94`
- Children: `92915d2f-d351-4657-a767-9c600174d9db`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
gdzie jest dialog z przedstawieniem się?
```

### Other original content fields

```json
{"content_type":"text"}
```

## assistant — 2026-12-15T10:27:23Z

- Message ID: `92915d2f-d351-4657-a767-9c600174d9db`
- Node ID: `92915d2f-d351-4657-a767-9c600174d9db`
- Parent: `088e1350-caff-4a3d-949c-1e116d3c1151`
- Children: `7cef82ad-3ef0-4a37-9bc2-4559a52bc5c5`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Locating introductions","content":"I’m checking the available context: Mira’s self-introduction appears in her Tier 6 dialogue, where she reveals “Mirabel.” I don’t see enough code here to identify a separate introductory line for Kael precisely.","chunks":[],"finished":true}],"source_analysis_msg_id":"18b9415d-5a03-4cdd-93ac-54d2534534f7"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Locating introductions","content":"I’m checking the available context: Mira’s self-introduction appears in her Tier 6 dialogue, where she reveals “Mirabel.” I don’t see enough code here to identify a separate introductory line for Kael precisely.","chunks":[],"finished":true}],"source_analysis_msg_id":"18b9415d-5a03-4cdd-93ac-54d2534534f7"}
```

### Original message metadata

```json
{"tool_icons":[],"content_references":[],"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"c307cafc-cbf0-453b-ba51-3790eea95066"}
```

## assistant — 2026-12-15T10:27:24Z

- Message ID: `7cef82ad-3ef0-4a37-9bc2-4559a52bc5c5`
- Node ID: `7cef82ad-3ef0-4a37-9bc2-4559a52bc5c5`
- Parent: `92915d2f-d351-4657-a767-9c600174d9db`
- Children: `529c1ddb-9f76-4e84-84d1-c7439fd8f130`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 8s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 8s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"92915d2f-d351-4657-a767-9c600174d9db"}
```

## assistant — 2026-12-15T10:27:24Z

- Message ID: `529c1ddb-9f76-4e84-84d1-c7439fd8f130`
- Node ID: `529c1ddb-9f76-4e84-84d1-c7439fd8f130`
- Parent: `7cef82ad-3ef0-4a37-9bc2-4559a52bc5c5`
- Children: ``
- Current node: `true`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
W kodzie, który wcześniej przesłałeś, mam odnotowane tylko jedno takie miejsce:

- **Mira – Section 9, jej dialog Tier 6.** W tym dialogu ujawnia, że ma na imię **Mirabel**.

To jednak późne ujawnienie imienia, a nie pierwsze przedstawienie się podczas poznawania postaci.

W przypadku Kaela nie mam potwierdzonego dialogu, w którym sam podaje swoje imię.

Muszę też sprostować poprzednią odpowiedź: podałem instrukcje zmiany wyświetlanych nazw, ale nie wskazałem istniejących miejsc w kodzie, w których można je bezpiecznie wykonać.

**Najlepsze rozwiązanie:** wklej Section 9 oraz fragmenty pierwszych rozmów z Mirą i Kaelem. Wskażę dokładnie, gdzie zmienić nazwy wyświetlane przez grę, tak aby gracz poznawał imiona dopiero wtedy, kiedy postacie rzeczywiście mu je zdradzą.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"content_references":[],"view_state":{},"resolved_model_slug":"gpt-6-t-mini-mini","model_slug":"gpt-6-t-mini-mini","parent_id":"7cef82ad-3ef0-4a37-9bc2-4559a52bc5c5"}
```


