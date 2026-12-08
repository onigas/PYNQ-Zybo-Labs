# HW-11-Matrix-Operations-Accelerator-Project
## Mért eredmények (egy konkrét futásból)

### Egyszeres MAC (300 hívás átlaga)

| Mérés | Érték |
| :--- | :--- |
| ARM Python számítás | 10,30 µs / hívás |
| FPGA AXI körút | 95,86 µs / hívás |
| Arány | 9,30× (az FPGA hívás lassabb) |

### Batch MAC (3 ismétlés mediánja)

| N | Python (µs) | FPGA + AXI (µs) | Csak FPGA (µs) | Többletidő (µs) | Számítási arány | Gyorsulás |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 100 | 785,61 | 179,47 | 1,00 | 178,47 | 0,6 % | 4,38× |
| 1000 | 5027,59 | 188,24 | 10,00 | 178,24 | 5,3 % | 26,71× |
| 10000 | 49710,71 | 241,41 | 100,00 | 141,41 | 41,4 % | 205,92× |
| 100000 | 480854,32 | 1155,40 | 1000,00 | 155,40 | 86,6 % | 416,18× |

### Mátrix–vektor szorzás (elemenként `hw_mac`)

| Méret | MAC hívások | FPGA (ms) | NumPy (ms) |
| :--- | :--- | :--- | :--- |
| 2×2 | 4 | 0,55 | 0,0598 |
| 4×4 | 16 | 2,01 | 0,0697 |
| 8×8 | 64 | 7,24 | 0,0695 |
| 16×16 | 256 | 27,60 | 0,0935 |
| 32×32 | 1024 | 87,86 | 0,1157 |

## Értékelés

* **Batch üzemmód:** A gyorsulás a feladatméret növekedésével nő (4,4×-ről 416×-ra), mert a körülbelül 140–180 µs fix AXI/Python többletidő egyre kisebb részt tesz ki. `N = 100000` esetén a teljes idő 86,6 %-a már tényleges számítás.
* **Egyetlen MAC hívás:** Hívásonként az FPGA lassabb, mint a Python, mert az AXI-tranzakciók ára (kb. 96 µs) sokszorosa magának a számításnak.
* **Mátrix–vektor szorzás:** A megvalósítás ezért lassabb a NumPy-nál (32×32-nél kb. 760-szor): minden elemhez külön AXI-körút kell. Az idő jó közelítéssel a MAC hívások számával arányos (kb. 86 µs / hívás).

## Korlátok

* **Számábrázolás:** A MAC 8 bites előjel nélküli A és B, valamint 16 bites előjel nélküli C operandust fogad. Ezért a mátrix és a vektor elemei 0..15 közé vannak szorítva, hogy a részösszeg ne lépje túl a 16 bitet (32×32-nél a legrosszabb eset 32·15·15 = 7200, ami kisebb, mint 65535). Előjeles értékeket nem kezel.
* **Nincs valódi gyorsítás a `matvec` esetén:** A megoldás nem kihasználja, hanem szemlélteti az AXI-többletköltséget. Gyors megoldáshoz egy dedikált mátrix–vektor áramkör kellene, ami már FPGA-tervezés, és a feladat ezt nem kéri.
* **Fix minta a batch overlay-ben:** Az A, B, C értékek a PL-ben generálódnak (A +17, B +53, C +997 lépésenként), a felhasználó csak N-et adhat meg. Tetszőleges adatra nem használható.
* **Mérési ingadozás:** A Linux ütemezés és a Python miatt az eredmények futásról futásra eltérnek (pl. a 100 hívásos Python idő a két futásban 473 és 786 µs). Csak 3 ismétlés mediánja szerepel, ezért az értékek tájékoztató jellegűek.
* **Időmérés helye:** Az időmérés a gazdagépen történik: az `FPGA + AXI` idő tartalmazza a Python hívások és az MMIO olvasások idejét is. A `Csak FPGA` érték a PL belső ciklusszámlálójából és a 100 MHz órajelből számolt elméleti idő.
* **Eszközfüggőség:** A notebook a Zybo boardra és a megadott `.bit`/`.hwh` fájlokra épül. Másik boardon vagy másik overlayen az IP-nevek és címek eltérhetnek.
