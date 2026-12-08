# HW-09: FPGA-alapú szenzoradat-előfeldolgozás és heterogén teljesítménymérés

*Teljes projekt-dokumentáció, 10 perces előadási szövegkönyv és védési kérdés-válasz gyűjtemény (PYNQ-Z2 / Zynq-7020)*

> **Miről szól ez a dokumentum?**  
> Ez az összefoglaló három részből áll: (1) a teljes projekt részletes műszaki magyarázata az RTL hardvertől a Python driverig és a grafikonokig; (2) a 9 diás bemutatóhoz (HW09_eloadas.pdf) illeszkedő, szó szerint elmondható 8–9 perces előadási szövegkönyv; (3) várható védési kérdések és azonnali, szakszerű válaszok arra az esetre, ha az előadás közben vagy után belekérdeznek.


---

# I. Rész – A teljes projekt részletes műszaki magyarázata


## 1. Projekt célja és a Zynq-7020 heterogén architektúra

A **HW-09 FPGA Sensor Data Preprocessing** projekt a **TUL PYNQ-Z2** kártyán fut (**AMD/Xilinx Zynq-7020 SoC**, `xc7z020clg400-1`). A Zynq különlegessége, hogy egyetlen szilíciumtokon belül két alapvetően eltérő számítási egységet egyesít:

- **PS (Processing System):** Kétmagos **ARM Cortex-A9** processzor (650 MHz), 512 MB DDR3 RAM (512 KB közös L2 cache-sel) és az Ubuntu-alapú PYNQ Linux. Ez futtatja a Jupyter Notebookot, a Python kódot, a szoftveres OpenCV/NumPy képfeldolgozást, a DMA vezérlését és a Linux IIO szenzorolvasást.

- **PL (Programmable Logic):** **Artix-7** típusú programozható FPGA szövet (`100.0 MHz`-es `FCLK_CLK0` órajellel). Ebben fut a saját Verilog küszöböző IP magunk (`threshold_axis_0`), a nagy sebességű adatmozgató `axi_dma_0`, valamint a küszöbértéket fogadó `threshold_gpio`.

A PS és a PL között szándékosan **két külön AXI busz** dolgozik, mivel más jellegű a vezérlő és a tömeges pixel-forgalom:

| AXI interfész | Típus | Irány | Feladata a HW-09 projektben |

| --- | --- | --- | --- |

| `M_AXI_GP0` | AXI4-Lite (32 bit) | PS -> PL | Alacsony sávszélességű regiszterírás/olvasás: `axi_dma_0` indítása/állapota és a `threshold_gpio` 8-bites küszöbértékének beállítása. |

| `S_AXI_HP0` | AXI4 High-Performance | PL <-> DDR3 | Nagy sebességű közvetlen DDR3 memória-hozzáférés: a DMA az ARM CPU bevonása nélkül olvassa (`MM2S`) és írja vissza (`S2MM`) a képkockákat. |




## 2. A projekt fájlszerkezete és komponensei

| Fájl / Mappa | Szerepe a projektben |

| --- | --- |

| `hardware/rtl/threshold_axis.v` | Szintetizálható Verilog RTL modul: 32 bites AXI4-Stream küszöböző, órajelenként 4 db 8-bites pixelt dolgoz fel párhuzamosan. |

| `hardware/rtl/tb_threshold_axis.v` | Önellenőrző Verilog tesztpad: `100 MHz`-es órajellel, periodikus `m_axis_tready = 0` torlódással teszteli a `TLAST`, `TKEEP` és pixelértékek helyességét. |

| `hardware/build_hw09.tcl` | Vivado 2022.2 Tcl szkript: felépíti a `design_1` blokktervet (`ps7_0`, `axi_dma_0`, `threshold_gpio`, `threshold_axis_0`, interconnectek, reset) és legenerálja a bitstreamet. |

| `overlays/hw09_accelerator.bit` / `.hwh` | A lefordított FPGA bitstream és a hardver-leíró (Hardware Handoff) fájl, amelyből a PYNQ kiolvassa a fizikai címeket. |

| `tools/dma_threshold.py` | Python meghajtó (`ThresholdDMA`): kezeli az overlay betöltését, a DMA átvitelt, valamint méri a Zero-Copy DMA, az End-to-End DMA és a Tiszta FPGA időt. |

| `images/scene_256.png` | Alapértelmezett 256×256-os szürkeárnyalatos tesztkép (a skálázási tesztben 1920×1080-ig átméretezve). |

| `notebooks/HW09_...ipynb` és `_HU.ipynb` | Szinkronizált angol és magyar interaktív Jupyter dashboardok élő XADC grafikonnal, SW vs. HW méréssel, skálázási teszttel és riport-exporttal. |

| `presentation/HW09_eloadas.pdf` / `_EN.pdf` | 9 diás magyar és angol Beamer előadás TikZ ábrákkal és a PYNQ-Z2 kártyán mért valós diagramokkal. |




## 3. Az FPGA gyorsító (threshold_axis.v és axi_dma_0) működése

A képfeldolgozási művelet egy egyszerű, de nagy adatátvitelt igénylő küszöbözés (thresholding): minden 8-bites szürkeárnyalatos pixelre (`0..255`) igaz, hogy ha `pixel >= threshold`, akkor a kimenet `255` (`0xFF`), különben `0` (`0x00`).

- **4 pixeles SIMD csomagolás (32 bit/órajel):** Mivel az AXI4-Stream adatbusz 32 bites, minden órajelben **4 darab 8-bites pixel** érkezik egyszerre (`[7:0]`, `[15:8]`, `[23:16]`, `[31:24]`). A Verilog `generate` ciklus 4 párhuzamos komparátort hoz létre, így `100 MHz`-es órajelen a mag elméleti csúcssebessége **400 MPixel/mp (400 MB/mp)**.

- **1 mélységű elasztikus kimeneti regiszter:** A kimenet (`output_data`, `output_keep`, `output_last`, `output_valid`) regiszterelt. A visszacsatoló kézfogás képlete `s_axis_tready = !output_valid || m_axis_tready`. Ez azt jelenti, hogy amíg a kimeneti regiszter üres, vagy a fogadó fél (`S2MM`) kész az adat átvételére, addig a modul minden órajelben képes új adatot fogadni. Ha a busz megtorpan (`m_axis_tready == 0`), a meglévő adat biztonságosan megmarad a regiszterben, és a `s_axis_tready` azonnal 0-ra vált, így egyetlen pixel sem veszik el.

- **Miért kötelező előbb az S2MM-et indítani?** A `dma_threshold.py` előbb hívja meg a `recvchannel.transfer(output_buffer)` parancsot (S2MM), és csak utána a `sendchannel.transfer(input_buffer)`-t (MM2S). Az AXI DMA fogadó oldala nem tudja előre a csomag végét; a `TLAST = 1` jelzésre vár az utolsó pixel-négyesnél. Ha az `MM2S` indulna előbb, a `TLAST` elveszhetne, és a `recvchannel.wait()` örökre befagyna (ezért van benne az 5 másodperces timeout védelem is).

- **Miért kell a képszélességnek 4-gyel oszthatónak lennie (width % 4 == 0)?** A Vivado blokktervben (`build_hw09.tcl`) a DRE (*Data Realignment Engine*) ki van kapcsolva (`c_include_mm2s_dre = 0`), hogy FPGA erőforrást takarítsunk meg. Emiatt a memória-átvitelnek 32-bites szóhatárra igazítottnak kell lennie, amit a `pynq.allocate` biztosít.

- **Maximális DMA tranzakcióméret:** A DMA `c_sg_length_width = 23` beállítással készült (Scatter-Gather nélkül, Simple módban), így egy tranzakcióban legfeljebb `2^23 - 1 = 8,388,607` bájt (kb. 8 MB) vihető át. A legnagyobb tesztképünk (`1920×1080 = 2,073,600` bájt) bőven belefér ebbe a korlátba.


![1. ábra: Az eredeti bemenet (scene_256.png), a CPU (OpenCV/NumPy) és az FPGA (AXI4-Stream) kimenete – 0 eltérő pixel a 65 536-ból.](../presentation/figures/pixel_preview.png)

*1. ábra: Az eredeti bemenet (scene_256.png), a CPU (OpenCV/NumPy) és az FPGA (AXI4-Stream) kimenete – 0 eltérő pixel a 65 536-ból.*


## 4. Miért tűnt lassúnak a hardver a buszon? – A 3 időréteg

A projekt egyik legfontosabb mérnöki felismerése az volt, hogy a korábbi naiv mérésben az FPGA lassabbnak látszott, mint a CPU. Ennek oka, hogy a `ThresholdDMA.process()` metódus **minden egyes képkockánál** újrafoglalta és felszabadította a Linux CMA DMA memóriapuffereket (`pynq.allocate()` + `.close()`), és Pythonból oda-vissza másolta a képet.

A kibővített `tools/dma_threshold.py` ezért **három külön rétegre** bontja a hardveres mérést:

| Réteg | Hogyan mérjük / számoljuk? | Valós eredmény @ 1920×1080 | Mit mutat meg? |

| --- | --- | --- | --- |

| **1. Tiszta FPGA mag** (`pure_fpga_us`) | `((N_pixel / 4) + 1) / f_PL` (`100 MHz`) | **5.184 ms** (0.4%) — **193 FPS** | Magának az RTL áramkörnek a tiszta feldolgozási ideje busz- és OS-overhead nélkül (`256×256`-nál `163.85 µs` ≈ `6103 FPS`). |

| **2. Zero-Copy AXI DMA** (`benchmark_zero_copy`) | Előre allokált CMA pufferek, csak `transfer` + várakozás | **29.708 ms** (`+24.524 ms` busz/driver = 1.8%) — **34 FPS** | A valós AXI DMA + Linux/PYNQ driver költsége felesleges memória-allokáció nélkül. |

| **3. Teljes End-to-End** (`benchmark_end_to_end`) | `allocate` + `memcpy` be + DMA + `memcpy` ki + `close` | **1378.973 ms** (`+1349.264 ms` alloc/copy = **97.8%**) — **1 FPS** | Miért lassú a naiv Python hívás: az idő **97.8%-a** nem az FPGA-n, hanem a Linux CMA allokáción és CPU másoláson megy el! |




![2. ábra: A PYNQ-Z2 kártyán mért 1920×1080-as késleltetés felbontása – a tiszta FPGA csak 0.4%, a CMA allokáció + másolás 97.8%.](../presentation/figures/panel_breakdown.png)

*2. ábra: A PYNQ-Z2 kártyán mért 1920×1080-as késleltetés felbontása – a tiszta FPGA csak 0.4%, a CMA allokáció + másolás 97.8%.*


## 5. SW CPU vs. HW FPGA és a Cache-hatás (256×256 -> 1920×1080)

A szoftveres oldalon két CPU-referenciát mérünk: a **NumPy** (`np.where`) megoldást, amely Python hívásokat és ideiglenes logikai/`int64` tömböket foglal, valamint a gépi kódú C++ **OpenCV** (`cv2.threshold`) függvényt, amely az ARM Cortex-A9 **NEON SIMD** vektoros utasításait használja.

- **Full HD (1920×1080) mért eredmények:** SW NumPy: **4 FPS** | SW OpenCV: **19 FPS** | HW Zero-Copy DMA: **34 FPS** (1.8× gyorsabb az OpenCV-nél) | **HW Tiszta FPGA mag: 193 FPS** (**10.2× gyorsabb** az OpenCV-nél és **48.3×** a NumPy-nál!).

- **Miért változik az előny a képmérettel (Cache-hatás)?** A `256×256`-os kép mindössze **64 KB**, így teljes egészében elfér az ARM processzor **512 KB-os L2 gyorsítótárában (cache)**. Ekkor a CPU nagyon hatékony, miközben a Zero-Copy DMA-nál érződik a fix ~150–400 µs-os driver indulási költség. Amint azonban a kép kinövi az L2 cache-t (`1024×1024` = 1 MB, `1920×1080` = 2 MB), a CPU-t visszafogja a lassabb DDR3 elérés, az FPGA viszont tartja a folyamatos **400 MB/mp**-es adatfolyamot.


![3. ábra: Valós PYNQ-Z2 teljesítmény-összehasonlítás 1920×1080 felbontáson (logaritmikus skálán).](../presentation/figures/panel_sw_vs_hw.png)

*3. ábra: Valós PYNQ-Z2 teljesítmény-összehasonlítás 1920×1080 felbontáson (logaritmikus skálán).*


![4. ábra: Felbontás-skálázás 256×256-tól 1920×1080-ig.](../presentation/figures/panel_scaling.png)

*4. ábra: Felbontás-skálázás 256×256-tól 1920×1080-ig.*


## 6. XADC telemetria, IIO matek és a Python GIL megkerülése

- **Linux IIO alrendszer:** A Zynq beépített 12-bites XADC átalakítóját a kernel a `/sys/bus/iio/devices/iio:device*` virtuális fájlokon át teszi elérhetővé. A kód név alapján (`name == 'xadc'`) keresi meg az eszközt, így nem függ az eszközsorszámtól.

- **Fizikai átváltás:** A nyers 12-bites (`0..4095`) ADC értékből a `Fizikai_Érték = (Raw + Offset) * Scale / 1000.0` képlet adja meg a hőmérsékletet (`°C`) és a belső magfeszültséget (`VCCINT`, V), mivel az IIO milli-egységekben adja a skálát.

- **Arányos (P) ventilátor és derivált:** `40 °C`-tól `55 °C`-ig lineárisan `0%`-ról `100%`-ra skálázott virtuális hűtés, valamint az utolsó 4 minta (`4 × 0.5 s = 2 s`) különbségéből számított melegedési meredekség.

- **Miért `multiprocessing` a CPU terheléshez?** A **Python GIL** (*Global Interpreter Lock*) miatt egy folyamaton belül több `threading.Thread` egyszerre csak 1 Python bájtkódot futtató szálat enged, így csak 1 ARM magot terhelne le (`50%`). Két önálló `mp.Process` (`500×500`-as `float32` mátrixszorzás) mindkét ARM Cortex-A9 magot és az FPU-t 100%-ra hajtja.

- **Valós mért hőgörbe (`hw09_benchmark_log.csv`, 86 minta, 953.4 s):** A normál és FPGA tesztek alatt a hőmérséklet ~`46.4–47.5 °C` között maradt; a `Stress ON` aktiválásakor felugrott **48.60 °C**-ra (átlépve a `48 °C`-os figyelmeztető határt, 6 figyelmeztető minta), majd a `Stress OFF` után gyorsan visszahűlt (`VCCINT` végig `1.0254–1.0276 V` között maradt).


![5. ábra: A szinkronizált Dashboard teljes 4-paneles élő riportja.](../presentation/figures/hw09_sw_vs_hw_report.png)

*5. ábra: A szinkronizált Dashboard teljes 4-paneles élő riportja.*


## 7. Szoftverstabilitás: A matplotlib 3.1.2 többszálúsági hiba megoldása

A PYNQ 3.0.1 rendszerben található `matplotlib 3.1.2` C++ FreeType (`FT2Font`) és `mathtext` gyorsítótára **nem szálbiztos**: amikor a háttérszálon futó `monitor_loop` és a Jupyter főszála egyidejűleg rajzolt `plt.show()`-val, `RuntimeError: In draw_glyph_to_bitmap: glyph num is out of range` hiba lépett fel.

A megoldás háromlépcsős: (1) globális `_GLOBAL_MPL_LOCK` alatti, objektumorientált `Figure` + `FigureCanvasAgg` PNG-renderelés `io.BytesIO` pufferbe és megjelenítés `IPython.display.Image`-ként; (2) logaritmikus tengelyen egyszerű számformázó (`FuncFormatter`) a `mathtext` elkerülésére; (3) az előző dashboard példány automatikus leállítása (`shutdown()`) a cella újrafuttatásakor.


---

# II. Rész – Előadási szövegkönyv (kb. 8–9 perc, max. 10 perc)

> **Használati útmutató az előadáshoz**  
> A szövegkönyv pontosan a 9 diás `HW09_eloadas.pdf` (illetve `HW09_presentation_EN.pdf`) felépítését követi. A dőlt betűs részek azt jelzik, mire mutass rá az adott dián. Normál tempóban elmondva ~8.5 perc, így marad bőven idő a végén kérdésekre is.


## 1. dia – Címdia [0:00 – 0:35]

„Üdvözlök mindenkit! A bemutatóm témája a HW-09-es FPGA-alapú szenzoradat-előfeldolgozás és heterogén teljesítménymérés, amelyet a PYNQ-Z2 fejlesztőkártyán valósítottam meg. A projekt célja két világ összekapcsolása egyetlen Zynq-7020-as chipen belül: egyrészt a chip fizikai hőmérsékletének és magfeszültségének valós idejű monitorozása, másrészt egy saját tervezésű FPGA képfeldolgozó gyorsító és az ARM processzor teljesítményének összehasonlítása.”


## 2. dia – Célkitűzés és a Zynq-7020 architektúra [0:35 – 1:40]

*[Mutass rá a jobb oldali ábrán a PS és a PL közötti két nyílra.]* „A Zynq-7020 két fő részből áll: felül látható a Processing System, vagyis a kétmagos ARM Cortex-A9 processzor és a DDR3 memória, amelyen a Linux és a Python fut. Alul pedig a Programmable Logic, vagyis a 100 MHz-en járó FPGA szövet.”

„Fontos architekturális döntés, hogy két külön AXI buszt használunk. A narancssárga M_AXI_GP0 buszon csak vezérlő parancsok mennek: innen állítjuk be egy AXI GPIO-n keresztül a 8-bites küszöbértéket, és innen indítjuk az AXI DMA-t. Maguk a pixelek azonban nem a processzoron keresztül utaznak, hanem a kék S_AXI_HP0 nagy sebességű buszon közvetlenül a DDR3 RAM és az FPGA között áramlanak. Így a CPU felszabadul a pixel-szintű másolás alól.”


## 3. dia – Az FPGA mag működése és pixelpontos ellenőrzés [1:40 – 2:45]

*[Mutass rá a 4 párhuzamos komparátorra és az alatta lévő képekre.]* „Nézzük meg, mi történik belül a saját Verilog modulomban, a `threshold_axis.v`-ben! A DMA-tól 32-bites AXI4-Stream csatornán érkezik az adat, ami órajelenként négy darab 8-bites szürkeárnyalatos pixelt jelent. A négy komparátor teljesen párhuzamosan, egyetlen órajel alatt eldönti mind a négy pixelről, hogy eléri-e a küszöböt.”

„A kimeneten egy úgynevezett egy mélységű elasztikus regiszter található. Ha a fogadó DMA átmenetileg nem tud adatot fogadni, a `s_axis_tready` jel azonnal megállítja a bemenetet adatvesztés nélkül. Szintén kritikus szabály, hogy Pythonból mindig előbb a fogadó `S2MM` csatornát kell elindítani, és csak utána az adó `MM2S`-t, különben elveszhet a képkocka végét jelző `TLAST` jel, és a DMA befagyna. Alul látható az ellenőrzés eredménye: a 256×256-os tesztképen a CPU és az FPGA kimenete között pontosan nulla eltérő pixel van – tehát az eredmény 100%-osan bitpontos.”


## 4. dia – XADC telemetria és a Python GIL megkerülése [2:45 – 3:55]

*[Mutass a bal felső hőmérsékleti görbére és a piros `Stress ON` vonalra.]* „A rendszer másik pillére a Zynq beépített XADC szenzorának olvasása a Linux IIO alrendszeren keresztül. A nyers 12-bites ADC értékből az offset és scale paraméterekkel számoljuk ki a valós hőmérsékletet Celsiusban és a magfeszültséget Voltban. A görbén jól látszik a teljes közel 16 perces mérés: miközben az FPGA tesztek futottak, a chip hőmérséklete stabilan 46–47 fok körül maradt.”

„Amikor viszont elindítottam a CPU terheléstesztet, a hőmérséklet azonnal felugrott 48.6 fokra, átlépve a 48 fokos figyelmeztető határt. Itt egy érdekes Pythonos sajátosságra is figyelnünk kellett: a Python GIL miatt a hagyományos többszálúság egyszerre csak egyetlen ARM magot tudna leterhelni. Ezért `multiprocessing`-et használtam, így két külön operációs rendszeri folyamat mindkét ARM Cortex-A9 magot 100%-ra hajtotta mátrixszorzással, ami azonnal látszott a hőgörbén.”


## 5. dia – Miért tűnt lassúnak a hardver a buszon? [3:55 – 5:10]

*[Mutass a jobb oldali piros-narancs-zöld sávdiagramra.]* „Most térjünk rá a projekt legfontosabb mérnöki tanulságára! Amikor először futtattam le a hardveres tesztet a hagyományos `process()` függvénnyel, meglepő módon nagyon lassúnak tűnt. Ezért szétbontottam a teljes futási időt három jól elkülönülő rétegre, és a jobb oldali ábra döbbenetes arányt mutat Full HD képen:”

„A teljes 1379 milliszekundumból maga az FPGA számítási ideje mindössze 5.184 milliszekundum – ez az egész időnek **0.4 százaléka**! Az AXI DMA és a Linux driver várakozása további 24.5 milliszekundum, vagyis 1.8 százalék. És mi viszi el a maradék **97.8 százalékot**, azaz majdnem 1.35 másodpercet? A képkockánkénti Linux CMA memória-allokáció és CPU-oldali memóriamásolás! Tehát nem az FPGA és nem is maga a számítás lassú, hanem az, ha Pythonból minden képkockánál újra foglaljuk a memóriát és visszahúzzuk az adatot.”


## 6. dia – SW CPU vs. HW FPGA teljesítmény (1920×1080) [5:10 – 6:10]

*[Mutass a zöld és narancssárga oszlopra a diagramon.]* „Ha igazságosan mérjük össze a feldolgozási teljesítményt Full HD felbontáson – tehát úgy, hogy a tiszta FPGA feldolgozást nézzük a buszos visszamásolás nélkül –, az eredmény magáért beszél. A Python NumPy 4 FPS-t tud, az ARM NEON utasításokkal optimalizált C++ OpenCV 19 FPS-t. Ezzel szemben a tiszta FPGA mag **193 FPS**-re képes, ami több mint **10-szeres gyorsulás** az OpenCV-hez és **48-szoros gyorsulás** a NumPy-hoz képest. És még a Zero-Copy DMA megoldás is – ahol már előre lefoglalt pufferekben, de ténylegesen átmegy az adat a buszon – **34 FPS**-sel majdnem kétszer gyorsabb az OpenCV-nél, miközben a CPU szinte teljesen pihen.”


## 7. dia – Felbontás-skálázás és a CPU Cache-hatás [6:10 – 7:05]

*[Mutass a zöld és kék görbe közötti ollóra balról jobbra haladva.]* „Készítettem egy skálázási tesztet is 256×256-tól egészen 1920×1080-ig. Kis, 256×256-os képen a kép mindössze 64 kilobájt, tehát kényelmesen befér az ARM processzor 512 kilobájtos L2 cache-ébe. Itt a Zero-Copy DMA-nál még érződik a driver fix indulási késleltetése, miközben a tiszta FPGA ideje 164 mikroszekundum, vagyis több mint 6100 FPS. Ahogy növeljük a felbontást 1–2 megabájtra, a kép kinövi a CPU cache-t, a memória-sávszélesség visszafogja a processzort, a fix driver-költség viszont eloszlik a nagyobb adatmennyiségen, így az FPGA tartja a stabil 400 MB/mp-es tempót.”


## 8. dia – Az interaktív Dashboard és szoftverarchitektúra [7:05 – 7:50]

„Mindehhez egy szinkronizált magyar és angol nyelvű interaktív Jupyter Dashboardot készítettem. A felületen újrafuttatás nélkül ki-be kapcsolható a buszrendszeri overhead, váltható az FPS és a milliszekundum nézet, valamint a lineáris és logaritmikus skála. A fejlesztés során megoldottam a PYNQ-n futó `matplotlib 3.1.2` többszálúsági hibáját is egy globális zárral védett, objektumorientált PNG renderelővel, így az élő hőmérséklet-rajzolás és a benchmarkok ütközésmentesen futnak együtt.”


## 9. dia – Összegzés és továbbfejlesztési irányok [7:50 – 8:30]

„Összegezve: igazoltuk a bitpontos hardveres működést, kimutattuk a 10-szeres–48-szoros gyorsulást Full HD képen, számszerűsítettük a 97.8%-os allokációs szűk keresztmetszetet, és XADC-vel mértük a CPU-terhelés hőhatását. Továbbfejlesztésként egy AXI VDMA gyűrűpufferrel vagy közvetlen kamera–FPGA–HDMI adatúttal a buszos visszatöltés teljesen kiiktatható, és az AXI4-Stream láncba további szűrők – például Sobel élkeresés vagy Gauss-szűrés – is befűzhetők változatlan FPS mellett. Köszönöm a figyelmet, szívesen válaszolok a kérdésekre!”


---

# III. Rész – Várható kérdések és válaszok („ha belekérdeznek”)


## A) Hardver, Verilog RTL és AXI DMA kérdések

- **1. Miért 4 pixelt dolgoz fel egyszerre az FPGA, miért nem 1-et vagy 8-at?**  
  *Rövid válasz:* Mert a Zynq `axi_dma_0` stream csatornája 32-bites (`4 × 8 bit = 32 bit`), így órajelenként pontosan 4 pixelt kapunk egyszerre.  
  *Háttér:* Ha csak 1 pixelt dolgoznánk fel órajelenként, a busz 75%-át elveszítenénk, vagy bonyolultabb szélesség-konverter kellene. 8 pixelhez 64-bites DMA és szélesebb `HP0` adatút kellene – ez könnyű bővítési irány lenne `800 MPixel/mp`-re.

- **2. Mire való az „1 mélységű elasztikus regiszter”, és miért nem csak `assign m_axis_tdata = thresholded` van a kódban?**  
  *Rövid válasz:* Az AXI4-Stream szabvány tiltja a kombinációs hurkot `TVALID` és `TREADY` között, és megköveteli az adat megőrzését torlódás (`m_axis_tready = 0`) esetén.  
  *Háttér:* Az `s_axis_tready = !output_valid || m_axis_tready` képlet megszakítja a kombinációs utat az `aclk` flip-flopokkal, biztosítja a tiszta időzítést (`WNS >= 0`), és mégis 100%-os (1 szó/órajel) áteresztést ad.

- **3. Mi történik, ha olyan képet adunk be, aminek a szélessége nem osztható 4-gyel (pl. 100×101)?**  
  *Rövid válasz:* A driver (`_validate_inputs`) szándékosan `ValueError`-ral leállítja, mert a Vivado tervben a DRE ki van kapcsolva.  
  *Háttér:* A `build_hw09.tcl`-ben `c_include_mm2s_dre = 0` van megadva az FPGA logika spórolása miatt. Ha tetszőleges szélesség kellene, bekapcsolható a DRE, vagy `TKEEP` bájtmaszkolással kezelhető az utolsó szó.

- **4. Honnan tudja az AXI DMA, hogy mikor ért véget a képkocka?**  
  *Rövid válasz:* A Verilog mag továbbítja a `s_axis_tlast` jelet a `m_axis_tlast`-ra, az utolsó pixel-négyesnél `TLAST = 1`.  
  *Háttér:* A DMA `MM2S` csatornája állítja elő a `TLAST`-ot a beállított bájthossz végén, a `threshold_axis` átengedi, és az `S2MM` ez alapján zárja le az átvitelt. Ezért kell az `S2MM`-et előbb elindítani (`recvchannel.transfer`), különben elvész a `TLAST`.

- **5. Mekkora képet tud kezelni maximum a jelenlegi hardver?**  
  *Rövid válasz:* Legfeljebb `8,388,607` bájtot (~8 MB), vagyis például egy `2048×2048`-as (4 MB) vagy `1920×1080`-as (2.07 MB) képet.  
  *Háttér:* A Vivado `axi_dma_0` `c_sg_length_width = 23` paramétere miatt a DMA hosszregisztere 23 bites (`2^23 - 1` bájt). Nagyobb képeknél vagy Scatter-Gather módot kell bekapcsolni, vagy sávokra (tile-okra) kell bontani a képet.

- **6. Hogyan tudja a Python futás közben megváltoztatni a küszöbértéket (0–255), újra kell hozzá fordítani a bitstreamet?**  
  *Rövid válasz:* Nem kell újrafordítani! Egy memóriába leképezett `AXI GPIO` (`threshold_gpio`) 8-bites kimenete köti össze a Pythont az RTL `threshold` bemenetével.  
  *Háttér:* A `self._gpio.write(0x00, th)` parancs az `M_AXI_GP0` buszon át egyetlen regiszterírással frissíti a küszöbértéket két képkocka között.


## B) Teljesítménymérés, Tiszta FPGA vs. Busz/DMA kérdések

- **7. A „Tiszta FPGA mag” ideje (5.184 ms / 193 FPS) mért érték vagy számolt elméleti érték?**  
  *Rövid válasz:* Ez egy **hardveresen determinisztikus** számítás (`pure_fpga_compute_us`) az RTL áramkör pontos órajelciklusaiból és a kiolvasott `FCLK0` órajelből (`100 MHz`), míg a **Zero-Copy DMA** (`34 FPS`) és az **End-to-End** (`1 FPS`) közvetlenül órával (`perf_counter_ns`) mért érték.  
  *Háttér:* Mivel a `threshold_axis.v` nem használ külső memóriát vagy elágazást, minden 4 pixel pontosan 1 órajel (+1 regiszter ciklus a végén). Azért választottuk szét a `benchmark_zero_copy`-t és a `pure_fpga_compute_us`-t, mert a jelenlegi bitstreamben nincs külön PL ciklusszámláló IP (pl. AXI Timer).

- **8. Miért vesz el 1349 ms-ot (97.8%-ot) a memória-allokáció 1920×1080-nál?**  
  *Rövid válasz:* Mert a `pynq.allocate()` minden egyes hívásnál új, fizikailag folytonos (CMA) memóriaterületet kér a Linux kerneltől, nullázza a puffert, leképezi (`mmap`), majd a végén a `.close()` felszabadítja.  
  *Háttér:* Egy 2 MB-os puffer kétszeri lefoglalása és a NumPy tömbök ide-oda másolása ARM processzoron nagyságrendekkel lassabb, mint maga az FPGA DMA átvitel. Ezért van a `benchmark_zero_copy`, ami egyszer foglalja le a puffert.

- **9. Valós rendszerben hogyan kerülnénk el a buszos visszatöltést (S2MM) is?**  
  *Rövid válasz:* Közvetlen hardveres videó-adatúttal: például MIPI/HDMI bemenet -> AXI4-Stream `threshold_axis` -> HDMI kimenet (vagy AXI VDMA triple-buffering).  
  *Háttér:* Ilyenkor a Python/CPU csak beállítja a küszöbértéket és statisztikát olvas, a képpixelek soha nem kerülnek át a Python memóriaterébe.

- **10. Miért tűnik a 256×256-os képen olyan jónak az OpenCV a Zero-Copy DMA-hoz képest?**  
  *Rövid válasz:* Két okból: (1) a `64 KB`-os kép befér az ARM `512 KB`-os L2 cache-ébe, (2) minden DMA indításnak van ~150–400 µs fix Linux driver és Python polling költsége.  
  *Háttér:* Kis adatnál ez a fix indulási idő nagyobb, mint maga az FPGA futási ideje (Amdahl-törvény). Nagyobb (`1024×1024`, `1920×1080`) képen a cache már nem elég, a driver-költség pedig eloszlik, így még a Zero-Copy DMA is gyorsabb lesz az OpenCV-nél (34 vs. 19 FPS).


## C) XADC, Linux IIO, Python GIL és szoftveres kérdések

- **11. Honnan tudjuk, hogy pontos a hőmérséklet- és feszültségmérés?**  
  *Rövid válasz:* A Linux IIO driver közvetlenül a Zynq belső XADC blokkjából olvassa a nyers 12-bites értéket és a gyári kalibrációs `offset` / `scale` paramétereket.  
  *Háttér:* Nem külső becslésről van szó, hanem a szilíciumlapkán lévő dióda-szenzor méréséről (`(Raw + Offset) * Scale / 1000.0`).

- **12. Miért multiprocessing-et használtál a CPU terheléshez, miért nem threading-et – és a monitorozáshoz miért jó a threading?**  
  *Rövid válasz:* A számítás-intenzív terhelést a Python GIL miatt csak `multiprocessing` tudja két ARM magra szétosztani; a monitorozás viszont I/O-intenzív (fél másodperces `sleep` + fájlolvasás), ahhoz könnyebb a `threading`.  
  *Háttér:* CPython-ban egy folyamaton belül egyszerre csak egy szál futtathat Python bájtkódot. A `mp.Process` külön Python-értelmezőt indít magonként.

- **13. Hogyan működik a hűtőventilátor a kártyán?**  
  *Rövid válasz:* A PYNQ-Z2 kártyán nincs fizikai ventilátor; a műszerfalon egy szoftveres arányos (P) szabályozó szimulációja látható.  
  *Háttér:* 40 °C-ig 0%, majd lineárisan nőve 55 °C-on éri el a 100%-ot (`clamp((T - 40) * 100 / 15, 0, 100)`), demonstrálva a zárt körű hőfelügyeletet.

- **14. Miért nem okoz többé RuntimeError: glyph num is out of range hibát a grafikon?**  
  *Rövid válasz:* Mert lecseréltem a nem szálbiztos `plt.show()`-t globális zár (`_GLOBAL_MPL_LOCK`) alatti `FigureCanvasAgg` PNG-renderelésre, és a log skálán kivettem a `mathtext` formázást.  
  *Háttér:* A PYNQ-n lévő `matplotlib 3.1.2` C++ FreeType gyorsítótára összeomlik, ha két szál egyszerre rajzol. A javítás óta 4 párhuzamos szálon is hiba nélkül fut.


## D) Bővítési és „mi lenne, ha...” kérdések

- **15. Egy bonyolultabb algoritmusnál (pl. Sobel élkeresés, Gauss-szűrő) mekkora lenne a gyorsulás?**  
  *Rövid válasz:* Drasztikusan nagyobb, akár 50–100× is a CPU-hoz képest!  
  *Háttér:* A küszöbözés a lehető legegyszerűbb pixelművelet (1 összehasonlítás/pixel), így a CPU még NEON-nal viszonylag gyors rajta. Egy 3×3-as vagy 5×5-ös konvolúciónál (9–25 szorzás+összeadás/pixel) a CPU munkája 10–25×-ösére nő, míg az FPGA sorközelítő (line-buffer) segítségével ugyanúgy 1 órajel alatt képes kiszámolni, változatlan FPS mellett!
