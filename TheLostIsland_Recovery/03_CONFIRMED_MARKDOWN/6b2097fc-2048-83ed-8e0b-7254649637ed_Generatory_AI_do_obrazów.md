# Generatory AI do obrazów

- Conversation ID: `6b2097fc-2048-83ed-8e0b-7254649637ed`
- Source file: `conversations-001.json`
- Created (UTC): `2026-12-15T01:29:32Z`
- Updated (UTC): `2026-12-15T01:30:52Z`
- Current node: `f4e1bc5c-4361-4698-b709-fa9f814d8c1b`
- Category: `PEWNA`

Węzły są wypisane w kolejności z mapowania źródłowego. Relacje `parent`/`children` zachowują rozgałęzienia; pustych węzłów nie pominięto.

## Węzeł strukturalny `decd2201-ff65-4d1d-a98a-7b590649f481` (bez wiadomości)

- Parent: ``
- Children: `bbb219d1-c068-41ac-a591-805724b845cd`

## user — 2026-12-15T01:29:44Z

- Message ID: `bbb219d1-c068-41ac-a591-805724b845cd`
- Node ID: `bbb219d1-c068-41ac-a591-805724b845cd`
- Parent: `decd2201-ff65-4d1d-a98a-7b590649f481`
- Children: `b6b60753-60ea-41c9-8827-67b6b8310319`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Jakie AI dobrze generuje obrazy?
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-15T01:29:46Z

- Message ID: `b6b60753-60ea-41c9-8827-67b6b8310319`
- Node ID: `b6b60753-60ea-41c9-8827-67b6b8310319`
- Parent: `bbb219d1-c068-41ac-a591-805724b845cd`
- Children: `24332870-d364-4317-a87b-f05e2eee0965`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Searched 12 websites","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"6ff27a16-9460-4ee8-9d34-c59fe5bb4450"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Searched 12 websites","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"6ff27a16-9460-4ee8-9d34-c59fe5bb4450"}
```

### Original message metadata

```json
{"tool_icons":["globe"],"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"2f663f6d-2e07-4f6f-a6bc-eda45cbc79f9"}
```

## assistant — 2026-12-15T01:29:46Z

- Message ID: `24332870-d364-4317-a87b-f05e2eee0965`
- Node ID: `24332870-d364-4317-a87b-f05e2eee0965`
- Parent: `b6b60753-60ea-41c9-8827-67b6b8310319`
- Children: `8c052e5c-2f8a-4d09-9ae5-6a526c2e6bb4`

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
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"b6b60753-60ea-41c9-8827-67b6b8310319"}
```

## assistant — 2026-12-15T01:29:44Z

- Message ID: `8c052e5c-2f8a-4d09-9ae5-6a526c2e6bb4`
- Node ID: `8c052e5c-2f8a-4d09-9ae5-6a526c2e6bb4`
- Parent: `24332870-d364-4317-a87b-f05e2eee0965`
- Children: `bbb218a9-82dd-4d99-bafa-c2a69dcaa481`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
Obecnie jest kilka bardzo dobrych AI do generowania obrazów, ale wybór zależy od tego, **czy zależy Ci na jakości pojedynczego obrazu, spójności postaci, możliwości edycji czy generowaniu wielu wariantów tej samej postaci**.

W przypadku tworzenia grafiki do gry (portrety NPC, profile, sylwetki, różne ubrania i przedmioty) szczególnie ważna jest spójność wizualna. Nie wystarczy, żeby AI generowało ładne obrazy – musi umieć zachować tę samą twarz, fryzurę, proporcje i styl w kolejnych grafikach.

## Najlepsze generatory AI – porównanie

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="Midjourney AI fantasy character portrait cinematic digital art example" aspectRatio="1:1" maxWidth="108px"/>
    <box flex="1" gap={1}>
      **1. <Entity value="Midjourney" category="software" disambig="AI image generation platform"/>**
      <badge color="success">Najlepszy styl artystyczny</badge>
      - Bardzo wysoka jakość ilustracji.
      - Świetne postacie fantasy i realistyczne portrety.
      - Referencje postaci i stylu.
      - Minusy: płatny, czasem trudniejsza kontrola szczegółów.
      <text color="secondary" size="xs"><Link url="https://www.midjourney.com/" title="Strona Midjourney"/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Google Gemini Nano Banana AI character consistent portrait illustration examples" aspectRatio="1:1" maxWidth="108px"/>
    <box flex="1" gap={1}>
      **2. <Entity value="Google Gemini – Nano Banana" category="software" disambig="Google AI image generation and editing"/>**
      <badge color="success">Najlepsza spójność postaci</badge>
      - Praca na kilku obrazach referencyjnych.
      - Zmiana ubioru, pozy, otoczenia.
      - Dobra edycja przez polecenia tekstowe.
      - Szczególnie interesujący przy tworzeniu wielu ujęć NPC.
      <text color="secondary" size="xs"><Link url="https://gemini.google.com/" title="Gemini"/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="ChatGPT AI generated detailed fantasy character portrait digital painting" aspectRatio="1:1" maxWidth="108px"/>
    <box flex="1" gap={1}>
      **3. <Entity value="ChatGPT Images" category="software" disambig="OpenAI image generation"/>**
      <badge color="success">Najlepsza edycja rozmową</badge>
      - Generowanie i poprawianie obrazów.
      - Możliwość korzystania z obrazów referencyjnych.
      - Precyzyjne poprawki bez tworzenia wszystkiego od nowa.
      - Dobre rozumienie rozbudowanych instrukcji.
      <text color="secondary" size="xs"><Link url="https://chatgpt.com/" title="ChatGPT"/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Leonardo AI fantasy RPG character concept art portrait examples" aspectRatio="1:1" maxWidth="108px"/>
    <box flex="1" gap={1}>
      **4. <Entity value="Leonardo AI" category="software" disambig="AI art generation platform"/>**
      - Dobre narzędzia do grafiki do gier.
      - Referencje postaci i stylu.
      - Wiele modeli i ustawień.
      - Przydatny do concept artu.
      <text color="secondary" size="xs"><Link url="https://leonardo.ai/" title="Leonardo AI"/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Ideogram AI fantasy character illustration portrait examples" aspectRatio="1:1" maxWidth="108px"/>
    <box flex="1" gap={1}>
      **5. <Entity value="Ideogram" category="software" disambig="AI image generation platform"/>**
      - Dobre odwzorowywanie postaci z referencji.
      - Bardzo dobre generowanie tekstu w obrazach.
      - Przydatny do grafik interfejsu i materiałów promocyjnych.
      <text color="secondary" size="xs"><Link url="https://ideogram.ai/" title="Ideogram"/></text>
    </box>
  </row>
</box>
Źródła porównawcze: <Cite refs={["turn926338search0","turn926338search1","turn926338search3","turn926338search5"]}/>

## Co wybrałbym do Twojej gry Inform 7?

Moim zdaniem warto przetestować przede wszystkim trzy rozwiązania:

| Zadanie | Mój wybór |
|---|---|
| Pierwszy portret NPC | Midjourney |
| Ta sama twarz z różnych stron | Gemini |
| Zmiana ubrania i przedmiotów | Gemini lub ChatGPT |
| Edycja istniejącego portretu | ChatGPT |
| Grafiki koncepcyjne | Leonardo |

Szczególnie istotne będzie sprawdzenie, czy AI potrafi wygenerować tę samą postać jako:
- Portret frontalny.
- Portret 3/4.
- Profil.
- Widok od tyłu.
- Pełną sylwetkę.
- Warianty z przedmiotami i bez nich.

Żaden generator nie gwarantuje idealnej zgodności wszystkich tych ujęć. Najlepiej najpierw stworzyć wzorcowy wygląd postaci, a następnie wykorzystywać go jako referencję.

## Jedno ważne pytanie

{@body const [priority,setPriority] = DIL.useState("consistency")}
{@body const [budget,setBudget] = DIL.useState("both")}
{@body const [style,setStyle] = DIL.useState("realistic")}
<box border radius="lg" padding={3} gap={3}>
  **Co jest dla Ciebie najważniejsze?**
  <radio-group direction="col" value={priority} onChange={setPriority}>
    <radio value="consistency">Zachowanie tej samej postaci na kilkunastu obrazach</radio>
    <radio value="quality">Maksymalna jakość i szczegółowość obrazów</radio>
    <radio value="control">Precyzyjne sterowanie pozą, ubraniem i przedmiotami</radio>
    <radio value="speed">Szybkie generowanie dużej liczby grafik</radio>
  </radio-group>
  <divider color="subtle"/>
  **Budżet**
  <radio-group direction="col" value={budget} onChange={setBudget}>
    <radio value="free">Tylko darmowe</radio>
    <radio value="both">Darmowe i płatne – porównaj</radio>
    <radio value="paid">Mogę płacić za najlepszą jakość</radio>
  </radio-group>
  <divider color="subtle"/>
  **Styl graficzny gry**
  <radio-group direction="col" value={style} onChange={setStyle}>
    <radio value="realistic">Realistyczny</radio>
    <radio value="semi">Półrealistyczny / digital painting</radio>
    <radio value="fantasy">Fantasy / concept art</radio>
    <radio value="anime">Anime / manga</radio>
  </radio-group>
  <button block onClick={()=>GenUI.issueNewTurn("Dobierz najlepsze generatory AI do mojej gry Inform 7. Priorytet: "+priority+". Budżet: "+budget+". Styl: "+style+". Porównaj konkretne możliwości, ograniczenia i koszty.")}>Porównaj generatory dla mojej gry</button>
</box>
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"view_state":{"root":{"priority":"consistency","budget":"free","style":"fantasy"}},"content_references":[{"type":"hidden"}],"resolved_model_slug":"gpt-6-mini","search_result_groups":[{"domain":"renderreport.com","entries":[{"url":"https://renderreport.com/blog/best-ai-image-generators-character-consistency","title":"8 Best AI Image Generators for Character Consistency in 2026 | Render Report","snippet":"","attribution":"renderreport.com"},{"url":"https://renderreport.com/blog/best-ai-image-generators-with-reference-photo-upload","title":"7 Best AI Image Generators With a Reference Photo Upload in 2026 | Render Report","snippet":"","attribution":"renderreport.com"}]},{"domain":"dupple.com","entries":[{"url":"https://dupple.com/learn/best-ai-image-generators","title":"The 9 Best AI Image Generators in 2026 (Compared and Ranked)","snippet":"","attribution":"dupple.com"}]},{"domain":"www.dreamdrive.ai","entries":[{"url":"https://www.dreamdrive.ai/learn/cross-platform/ai-image-generators-compared/","title":"AI Image Generators Compared: Which One for What","snippet":"","attribution":"www.dreamdrive.ai"}]},{"domain":"elements.envato.com","entries":[{"url":"https://elements.envato.com/learn/best-ai-image-generators","title":"9 best AI image generators in 2026: Tested and ranked","snippet":"","attribution":"elements.envato.com"}]},{"domain":"thebenchmarklab.com","entries":[{"url":"https://thebenchmarklab.com/best-ai-image-generators","title":"Best AI Image Generators (2026) - 8 Compared and Ranked | Benchmark Lab","snippet":"","attribution":"thebenchmarklab.com"}]},{"domain":"ideogram.adawatools.com","entries":[{"url":"https://ideogram.adawatools.com/blog/best-ai-image-generators-consistent-characters/","title":"8 Best AI Image Generators for Consistent Characters (2026)","snippet":"","attribution":"ideogram.adawatools.com"}]},{"domain":"www.saasodds.com","entries":[{"url":"https://www.saasodds.com/blog/best-ai-for-generating-images","title":"Best AI for Generating Images in 2026: 10 Tools, Real Tests","snippet":"","attribution":"www.saasodds.com"}]},{"domain":"toonystory.com","entries":[{"url":"https://toonystory.com/blog/best-ai-for-character-consistency-2026","title":"Best AI for Character Consistency in 2026: 7 Image Generators Tested on 140 Images | ToonyStory","snippet":"","attribution":"toonystory.com"}]},{"domain":"ideogram.ai","entries":[{"url":"https://ideogram.ai/blog/best-ai-image-generators-consistent-characters/","title":"8 Best AI Image Generators for Consistent Characters (2026)","snippet":"","attribution":"ideogram.ai"}]},{"domain":"www.itechguides.com","entries":[{"url":"https://www.itechguides.com/top-ai-image-generators-in-2026-best-tools-by-use-case/","title":"Top AI Image Generators in 2026: Best Tools by Use Case","snippet":"","attribution":"www.itechguides.com"}]},{"domain":"aijourn.com","entries":[{"url":"https://aijourn.com/best-ai-image-generators-for-consistent-characters-tested-in-2026/","title":"Best AI Image Generators for Consistent Characters (Tested in 2026) | The AI Journal","snippet":"","attribution":"aijourn.com"}]},{"domain":"www.digitalcameraworld.com","entries":[{"url":"https://www.digitalcameraworld.com/buying-guides/best-ai-image-generator","title":"Best AI image generators in 2026: create realistic photographs without a camera","snippet":"The article compares AI image generators for photographers and artists, emphasizing that results, usability, cost, privacy, and training-data ethics vary, and that commercial safety is not guaranteed. Photoshop is the top choice for photo editing and compositing, with Generative Fill, Expand, Harmonize, and Remove tools; Adobe Firefly models are trained on licensed images, though subscriptions and credits can be costly. Firefly Boards is recommended for moodboarding, combining personal, stock, and AI assets on an infinite canvas with Content Credentials. Google Gemini, powered by Nano Banana 2, leads among chat-based tools for photorealism, prompt accuracy, and iterative edits. Flux 2 Dev offers free, customizable, private open-weight generation but requires technical skill and powerful hardware, and its commercial rights are uncertain. Perchance is the easiest free option, though output is low-resolution and less realistic; Ideogram remains strongest for rendering text. Testing used identical prompts to assess realism, prompt adherence, artifacts, editing, and usability. The article also explains that generators can be inconsistent, produce artifacts, and raise concerns about copyright, misinformation, misuse, and creative jobs.","thumbnail_url":"https://images.openai.com/static-rsc-1/B5N-OMmXL-KTRcq23BBNQTe0UdEcBJvvQuu5zUYS68QXpJ0Cg83TcxqjtA9hBsKL4wEFNmzk75oB1XGMZYDgbr8JcKb3gisyStMS_Jho1FteDwY6A__f2wTiW4ILeM5W","attribution":"www.digitalcameraworld.com"}]}],"model_slug":"gpt-6-mini","parent_id":"24332870-d364-4317-a87b-f05e2eee0965"}
```

## user — 2026-12-15T01:30:34Z

- Message ID: `bbb218a9-82dd-4d99-bafa-c2a69dcaa481`
- Node ID: `bbb218a9-82dd-4d99-bafa-c2a69dcaa481`
- Parent: `8c052e5c-2f8a-4d09-9ae5-6a526c2e6bb4`
- Children: `c7af5c21-9251-4519-a22c-03e3affb53ca`

### Original author object

```json
{"role":"user","name":null}
```

### Content part 1

```text
Dobierz najlepsze generatory AI do mojej gry Inform 7. Priorytet: consistency. Budżet: free. Styl: fantasy. Porównaj konkretne możliwości, ograniczenia i koszty.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"model_slug":"auto","image_results":[]}
```

## assistant — 2026-12-15T01:30:44Z

- Message ID: `c7af5c21-9251-4519-a22c-03e3affb53ca`
- Node ID: `c7af5c21-9251-4519-a22c-03e3affb53ca`
- Parent: `bbb218a9-82dd-4d99-bafa-c2a69dcaa481`
- Children: `0dffd783-44b7-48d7-ada4-b60ed9108049`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"thoughts","thoughts":[{"summary":"Searched 11 websites","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"9ab20dc0-7bfb-4c0d-91ec-ef0b813fa223"}
```

### Other original content fields

```json
{"content_type":"thoughts","thoughts":[{"summary":"Searched 11 websites","content":"","chunks":[],"finished":true}],"source_analysis_msg_id":"9ab20dc0-7bfb-4c0d-91ec-ef0b813fa223"}
```

### Original message metadata

```json
{"tool_icons":["globe"],"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"52512940-bcb5-452a-9eac-b423b8a7f703"}
```

## assistant — 2026-12-15T01:30:44Z

- Message ID: `0dffd783-44b7-48d7-ada4-b60ed9108049`
- Node ID: `0dffd783-44b7-48d7-ada4-b60ed9108049`
- Parent: `c7af5c21-9251-4519-a22c-03e3affb53ca`
- Children: `f4e1bc5c-4361-4698-b709-fa9f814d8c1b`

### Original author object

```json
{"role":"assistant","name":null}
```

### Original content object

```json
{"content_type":"reasoning_recap","content":"Worked for 10s"}
```

### Other original content fields

```json
{"content_type":"reasoning_recap","content":"Worked for 10s"}
```

### Original message metadata

```json
{"resolved_model_slug":"gpt-6-mini","model_slug":"gpt-6-mini","parent_id":"c7af5c21-9251-4519-a22c-03e3affb53ca"}
```

## assistant — 2026-12-15T01:30:38Z

- Message ID: `f4e1bc5c-4361-4698-b709-fa9f814d8c1b`
- Node ID: `f4e1bc5c-4361-4698-b709-fa9f814d8c1b`
- Parent: `0dffd783-44b7-48d7-ada4-b60ed9108049`
- Children: ``
- Current node: `true`

### Original author object

```json
{"role":"assistant","name":null}
```

### Content part 1

```text
# Rekomendacja generatorów AI do gry Inform 7

Przy Twoich kryteriach wybrałbym **Google Gemini (Nano Banana) jako główny generator, Leonardo AI jako uzupełnienie, a ChatGPT jako narzędzie do poprawek**.

Nie polecałbym na początku płacenia za Midjourney ani instalowania lokalnych modeli. Możesz osiągnąć dużo, korzystając z darmowych narzędzi.

Najważniejsza zasada: nie generujemy każdego portretu od zera. Tworzymy jeden wzorcowy wygląd NPC i na jego podstawie przygotowujemy kolejne warianty.

## 1. Porównanie generatorów

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="Google Gemini Nano Banana fantasy female character portrait digital painting" aspectRatio="3:4" maxWidth="112px"/>
    <box flex="1" gap={1}>
      **1. <Entity value="Google Gemini – Nano Banana" category="software" disambig="Google AI image generation"/>**
      <badge color="success">Mój pierwszy wybór</badge>
      **Cena:** 0 € w darmowym planie.

      - Referencje obrazów przy generowaniu.
      - Możliwość przesyłania kilku obrazów referencyjnych.
      - Edycja istniejących grafik.
      - Zachowywanie wyglądu postaci podczas kolejnych edycji.
      - Możliwość wyodrębnienia obiektu i uzyskania przezroczystego tła.

      **Ograniczenia:** limity generowania, mniejsza kontrola techniczna nad pozą i kompozycją niż w zaawansowanych narzędziach.
      <text color="secondary" size="xs"><Link url="https://gemini.google.com/" title="Gemini"/> · <Cite refs={["turn374687search2","turn374687search5"]}/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Leonardo AI fantasy RPG female character portrait concept art" aspectRatio="3:4" maxWidth="112px"/>
    <box flex="1" gap={1}>
      **2. <Entity value="Leonardo AI" category="software" disambig="AI image generation platform"/>**
      <badge color="success">Najlepsze uzupełnienie</badge>
      **Cena:** 0 € – 150 tokenów dziennie.

      - Character Reference.
      - Style Reference.
      - Content Reference.
      - Narzędzia do kontrolowania pozy i kompozycji.
      - Duży wybór modeli ilustracyjnych.

      **Ograniczenia:** część narzędzi referencyjnych i modeli jest ograniczona w darmowym planie. Brak możliwości trenowania własnego modelu na darmowym koncie.
      <text color="secondary" size="xs"><Link url="https://leonardo.ai/" title="Leonardo AI"/> · <Cite refs={["turn208472search1","turn374687search3"]}/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="ChatGPT generated fantasy RPG character portrait realistic digital painting" aspectRatio="3:4" maxWidth="112px"/>
    <box flex="1" gap={1}>
      **3. <Entity value="ChatGPT Images" category="software" disambig="OpenAI image generation"/>**
      **Cena:** 0 € – ograniczona liczba generacji.

      - Edycja na podstawie poleceń tekstowych.
      - Możliwość dostarczania obrazów referencyjnych.
      - Poprawianie szczegółów twarzy, ubioru i otoczenia.
      - Dobre narzędzie do iteracyjnego dopracowywania wyglądu.

      **Ograniczenia:** limity darmowego planu i brak gwarancji identyczności postaci między niezależnymi generacjami.
      <text color="secondary" size="xs"><Link url="https://chatgpt.com/" title="ChatGPT"/> · <Cite refs={["turn374687search1","turn374687search6"]}/></text>
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Stable Diffusion fantasy character concept art portrait illustration" aspectRatio="3:4" maxWidth="112px"/>
    <box flex="1" gap={1}>
      **4. <Entity value="Stable Diffusion / FLUX + ComfyUI" category="software" disambig="Local AI image generation workflow"/>**
      <badge color="info">Największy potencjał techniczny</badge>
      **Cena:** 0 € za oprogramowanie i modele z odpowiednimi darmowymi licencjami.

      - IP-Adapter i PuLID do zachowania tożsamości postaci.
      - ControlNet do kontroli pozy i sylwetki.
      - Możliwość trenowania LoRA na konkretnym NPC.
      - Powtarzalne ustawienia i workflow.

      **Ograniczenia:** wymaga instalacji, konfiguracji i odpowiedniego GPU. Największa krzywa uczenia.
      <text color="secondary" size="xs"><Link url="https://www.comfy.org/" title="ComfyUI"/> · <Cite refs={["turn208472search3","turn208472search4"]}/></text>
    </box>
  </row>
</box>

## 2. Porównanie pod kątem Twoich portretów NPC

Ocena praktyczna, a nie laboratoryjny benchmark:

| Funkcja | Gemini | Leonardo | ChatGPT | ComfyUI |
|---|---:|---:|---:|---:|
| Ta sama twarz | 5/5 | 4/5 | 4/5 | 5/5* |
| Różne kąty twarzy | 4/5 | 4/5 | 4/5 | 5/5* |
| Różne ubrania | 5/5 | 4/5 | 4/5 | 5/5 |
| Przedmioty NPC | 5/5 | 4/5 | 4/5 | 5/5 |
| Kontrola pozy | 3/5 | 4/5 | 3/5 | 5/5 |
| Łatwość obsługi | 5/5 | 4/5 | 5/5 | 2/5 |
 
<text color="secondary" size="xs">* Przy odpowiedniej konfiguracji, modelu i referencjach. Oceny są orientacyjne i nie stanowią gwarancji wyników.</text>

## 3. Jak zorganizowałbym generowanie postaci?

W Twoim projekcie masz kilka rodzajów obrazów tej samej postaci. Dlatego proponuję następujący system:

<box border radius="lg" padding={3} gap={3}>
  **Etap A – wzorzec postaci**
  <AsyncImageGroup query={["fantasy RPG female character front facing neutral expression detailed portrait digital painting","fantasy RPG female character three quarter face portrait detailed concept art"]} aspectRatio="5:4" layout="carousel"/>
  - Portret frontalny.
  - Portret 3/4.
  - Dokładnie ustalone cechy twarzy, włosy, wiek i budowa ciała.
  <divider color="subtle"/>
  **Etap B – różne ujęcia**
  <AsyncImageGroup query={["fantasy female RPG character side profile full head portrait digital painting","fantasy female RPG character back view head shoulders hair digital painting","fantasy female RPG character full body front view concept art"]} aspectRatio="5:4"/>
  - Profil.
  - Tył głowy.
  - Pełna sylwetka.
  - Sylwetka 3/4.
  <divider color="subtle"/>
  **Etap C – warianty wyposażenia**
  <AsyncImageGroup query={["fantasy female RPG character portrait wearing leather necklace digital painting","fantasy female RPG character portrait without necklace same style digital painting"]} aspectRatio="5:4"/>
  - Bez przedmiotu.
  - Z przedmiotem A.
  - Z przedmiotem B.
  - Z kilkoma przedmiotami.
  <divider color="subtle"/>
  **Etap D – warianty emocjonalne**
  <AsyncImageGroup query={["fantasy RPG female character neutral expression portrait","fantasy RPG female character smiling portrait","fantasy RPG female character angry expression portrait"]} aspectRatio="5:4"/>
  - Neutralna mina.
  - Uśmiech.
  - Smutek.
  - Złość.
</box>

Ważne: obrazy z różnych etapów powinny korzystać z tego samego wzorca. Nie tworzyłbym osobnego, niezależnego promptu dla każdego wariantu.

## 4. Koszty – co rzeczywiście dostajesz za darmo?

| Generator | Darmowy dostęp | Najważniejsze ograniczenie |
|---|---|---|
| Gemini | Tak | Zmienny limit generacji |
| Leonardo | 150 tokenów/dzień | Ograniczone referencje |
| ChatGPT | Tak | Ograniczony limit generacji |
| ComfyUI | Tak | Własny sprzęt i czas konfiguracji |
| Midjourney | Brak stałego darmowego planu | Subskrypcja od 8 USD/mies. |

Źródła: oficjalne cenniki <Cite refs={["turn208472search0","turn208472search1","turn374687search7","turn374687search5"]}/>.

**Uwaga dotycząca praw do grafik:** Leonardo informuje, że przy darmowych generacjach zachowuje własność wygenerowanych obrazów, ale przyznaje użytkownikowi bezterminową, ogólnoświatową licencję royalty-free, również do zastosowań komercyjnych. Przed publikacją gry warto sprawdzić aktualne warunki każdego dostawcy. <Cite refs={["turn208472search1","turn374687search2"]}/>

## 5. Mój konkretny plan działania

Nie instalowałbym jeszcze ComfyUI. Zacząłbym od testu Gemini i Leonardo.

1. Wybieramy jednego NPC, np. Mirę.
2. Generujemy jej wzorcowy portret.
3. Sprawdzamy, czy można uzyskać profil i widok 3/4 bez zmiany twarzy.
4. Sprawdzamy wariant z przedmiotem i bez niego.
5. Porównujemy wyniki obu generatorów.
6. Dopiero wtedy wybieramy narzędzie do produkcji pozostałych postaci.

---

## 6. Dwie kwestie techniczne, które chciałbym ustalić

{@body const [gpu,setGpu] = DIL.useState("unknown")}
{@body const [resolution,setResolution] = DIL.useState("1024")}
{@body const [background,setBackground] = DIL.useState("both")}
<box border radius="lg" padding={3} gap={3}>
  **1. Jaka karta graficzna znajduje się w Twoim komputerze?**
  <radio-group direction="col" value={gpu} onChange={setGpu}>
    <radio value="nvidia">NVIDIA GeForce RTX</radio>
    <radio value="nvidia-older">NVIDIA GeForce GTX lub starsza RTX</radio>
    <radio value="amd">AMD Radeon</radio>
    <radio value="intel">Intel Graphics</radio>
    <radio value="unknown">Nie wiem / muszę sprawdzić</radio>
  </radio-group>
  <divider color="subtle"/>
  **2. Jakiej rozdzielczości potrzebujesz?**
  <radio-group direction="col" value={resolution} onChange={setResolution}>
    <radio value="512">512 × 512 – małe portrety</radio>
    <radio value="1024">1024 × 1024 – standardowe portrety</radio>
    <radio value="2048">2048 × 2048 – wysoka szczegółowość</radio>
  </radio-group>
  <divider color="subtle"/>
  **3. Czy potrzebujesz przezroczystego tła?**
  <radio-group direction="col" value={background} onChange={setBackground}>
    <radio value="transparent">Tak, wszystkie postacie bez tła</radio>
    <radio value="background">Nie, obrazy z tłem</radio>
    <radio value="both">Obie wersje – postać i osobne tło</radio>
  </radio-group>
  <button block onClick={()=>GenUI.issueNewTurn("Moje wymagania techniczne dla generowania grafik Inform 7: GPU: "+gpu+"; rozdzielczość: "+resolution+"; tło: "+background+". Przygotuj optymalny darmowy workflow, uwzględniając ComfyUI, jeśli ma sens.")}>Dopasuj workflow</button>
</box>

Te informacje pozwolą ustalić, czy warto korzystać z lokalnego generowania obrazów, które przy odpowiedniej konfiguracji daje znacznie większą kontrolę nad spójnością NPC niż typowe generatory internetowe.
```

### Other original content fields

```json
{"content_type":"text"}
```

### Original message metadata

```json
{"view_state":{},"content_references":[{"type":"hidden"}],"resolved_model_slug":"gpt-6-mini","search_result_groups":[{"domain":"www.midjourney.com","entries":[{"url":"https://www.midjourney.com/pricing?trk=public_profile__posts-text","title":"Midjourney Pricing & Plans","snippet":"","attribution":"www.midjourney.com"}]},{"domain":"leonardo.ai","entries":[{"url":"https://leonardo.ai/pricing","title":"Leonardo.Ai Pricing: Individual, Team & API Plans | Leonardo.Ai","snippet":"","attribution":"leonardo.ai"},{"url":"https://leonardo.ai/pricing","title":"Leonardo.Ai Pricing: Individual, Team & API Plans | Leonardo.Ai","snippet":"","attribution":"leonardo.ai"},{"url":"https://leonardo.ai/pricing?via=rinat%2F","title":"Leonardo.Ai Pricing: Individual, Team & API Plans | Leonardo.Ai","snippet":"","attribution":"leonardo.ai"}]},{"domain":"www.datacamp.com","entries":[{"url":"https://www.datacamp.com/blog/best-free-ai-image-generators","title":"Best Free AI Image Generators in 2026: A Full Guide | DataCamp","snippet":"","attribution":"www.datacamp.com"}]},{"domain":"dupple.com","entries":[{"url":"https://dupple.com/learn/best-free-ai-image-generators-no-restrictions","title":"Free AI Image Generators, Fewest Restrictions (2026)","snippet":"","attribution":"dupple.com"},{"url":"https://dupple.com/learn/best-free-ai-image-generators","title":"Best Free AI Image Generators 2026: Daily Limits Compared","snippet":"","attribution":"dupple.com"}]},{"domain":"gravitydevops.com","entries":[{"url":"https://gravitydevops.com/free-ai-image-generators-consistent-characters/","title":"Best Free AI Image Generators for Consistent Characters: 7 Compared - GravityDevOps","snippet":"","attribution":"gravitydevops.com"}]},{"domain":"toolchase.com","entries":[{"url":"https://toolchase.com/blog/best-free-ai-image-generators-tested/","title":"Best Free AI Image Generators 2026 (9 Tools Tested) | ToolChase","snippet":"","attribution":"toolchase.com"}]},{"domain":"help.openai.com","entries":[{"url":"https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq","title":"ChatGPT Free Tier FAQ | OpenAI Help Center","snippet":"","attribution":"help.openai.com"},{"url":"https://help.openai.com/en/articles/11084440-images-in-chatgpt","title":"Images in ChatGPT | OpenAI Help Center","snippet":"","attribution":"help.openai.com"}]},{"domain":"support.google.com","entries":[{"url":"https://support.google.com/gemini/answer/14286560?hl=en-Documentation","title":"Generate & edit images with Gemini Apps - Computer - Gemini Apps Help","snippet":"","attribution":"support.google.com"},{"url":"https://support.google.com/gemini/answer/14286560?co=GENIE.PlatformDesktop&hl=en","title":"Generate & edit images with Gemini Apps - Computer - Gemini Apps Help","snippet":"","attribution":"support.google.com"},{"url":"https://support.google.com/gemini/answer/14286560?gl=US&hl=en","title":"Generate & edit images with Gemini Apps - Computer - Gemini Apps Help","snippet":"","attribution":"support.google.com"},{"url":"https://support.google.com/gemini/answer/14286560?hl=en-6","title":"Generate & edit images with Gemini Apps - Computer - Gemini Apps Help","snippet":"","attribution":"support.google.com"}]},{"domain":"intercom.help","entries":[{"url":"https://intercom.help/leonardo-ai/en/articles/8497988-image-guidance","title":"Image Guidance | Leonardo.Ai Help Center","snippet":"","attribution":"intercom.help"}]},{"domain":"gemini.google","entries":[{"url":"https://gemini.google/overview/image-generation/","title":"Nano Banana 2 - Gemini AI image generator & photo editor","snippet":"","attribution":"gemini.google"}]},{"domain":"chatgpt.com","entries":[{"url":"https://chatgpt.com/pricing/?type=standard","title":"Plans and Pricing | ChatGPT","snippet":"","attribution":"chatgpt.com"},{"url":"https://chatgpt.com/fr-FR/pricing/","title":"Forfaits et tarifs | ChatGPT","snippet":"","attribution":"chatgpt.com"}]}],"model_slug":"gpt-6-mini","parent_id":"0dffd783-44b7-48d7-ada4-b60ed9108049"}
```


