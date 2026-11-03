= Прилог 4. Поступак за понављање резултата <dodatak-4>

Пројекат CoinGlithc може се преузети клонирањем
#link("https://github.com/Mihajlovicka/budget_planner")[репозиторијума на GitHub-у].

```text
git clone https://github.com/Mihajlovicka/budget_planner.git
cd budget_planner
```

Датотеке за пример из шестог поглавља налазе се на следећим путањама
у односу на основни директоријум пројекта:

- Модел породичног буџета — `examples/thesis/porodicni-budzet.budget`.
- Дневник стварних трансакција — `examples/ledger/01-osnovni/stvarno.ledger`.
- Проширење за Visual Studio Code — `vscode-budgetdsl/budget-dsl-0.3.1.vsix`.

Симулација обухвата период
од јануара до марта 2026. године. За поређење се користе јануар и фебруар,
за које дневник садржи податке о уплатама и трошковима.

*Припрема окружења.* Команде су дате за Windows командну линију (`cmd`)
и покрећу се из основног директоријума пројекта. Потребни су Python 3.10
или новији и Ledger CLI доступан командом `ledger`. При првом покретању
креира се виртуелно окружење и инсталира пакет из пројекта.

```text
py -m venv .venv
.venv\Scripts\activate.bat
python -m pip install -e ".[lsp]"
ledger --version
```

*Провера и симулација.* У наставку променљиве `PLAN` и `OUT` означавају
путање до модела и излазног директоријума. После успешне провере команда
`run` генерише HTML извештај са отвореним месечним детаљима.

```text
set "PLAN=examples\thesis\porodicni-budzet.budget"
set "OUT=typst-ftn\rezultati"
python main.py validate "%PLAN%"
python main.py run "%PLAN%" --start-date 2026-01-01 --months 3 ^
  --format html --full-log -o "%OUT%\porodicni-budzet.html"
```

У прегледачу отворити `porodicni-budzet.html` из излазног директоријума.
У марту последња рата за телефон износи 110,66 EUR. Након те уплате
дуговање је отплаћено. За путовање је тада уштеђено 1.200 EUR, а на
текућем рачуну преостаје 943,34 EUR.

*Поређење са дневником.* У истом командном прозору најпре се извози дневник
у CSV датотеку. Команда `compare` чита ту датотеку и пореди забележене
износе са планом за два изабрана месеца.

```text
ledger -f examples\ledger\01-osnovni\stvarno.ledger ^
  -o "%OUT%\stvarno.csv" csv
python main.py compare "%PLAN%" --actual "%OUT%\stvarno.csv" ^
  --month 2026-01 --months 2 -o "%OUT%\porodicni-ledger.html"
```

У извештају `porodicni-ledger.html` јануарски трошак хране износи 380 EUR,
што је за 30 EUR више од планираних 350 EUR. Трошак превоза од 35 EUR
издвојен је као непланирана ставка јер категорија `prevoz` није задата
у моделу. У фебруару је забележен приход од 2.050 EUR, што је за 134 EUR
мање од планираног прихода.

#block(breakable: false)[
*Паралелни приказ модела и извештаја у Visual Studio Code-у.*
Иста тромесечна симулација може се пратити док се мења текст буџета,
као на слици @fig:model-i-izvestaj. Додатак `[lsp]` из команде за
припрему окружења инсталира зависности језичког сервера.

+ У развојном окружењу отворити основни директоријум пројекта, у којем је
  припремљено окружење `.venv`. У приказу `Extensions` отворити мени
  `…`, изабрати `Install from VSIX…` и датотеку
  `vscode-budgetdsl/budget-dsl-0.3.1.vsix`. VSIX је формат инсталационог
  пакета проширења.
+ У подешавањима радног простора (`Settings → Workspace`) задати
  `budgetdsl.startDate` као `2026-01-01`, а `budgetdsl.months` као `3`.
+ Отворити `examples/thesis/porodicni-budzet.budget`. Док је модел активан,
  притиснути `Ctrl+Shift+P` и изабрати `Budget DSL: Open Preview`.
  Модел остаје лево, а извештај се отвара у панелу десно.
+ У блоку `income "Plata"` променити `amount 2000 EUR` у `amount 2100 EUR`.
  После кратке паузе у писању просечан месечни приход у десном панелу
  мења се са 2.061,33 EUR на 2.161,33 EUR, и пре чувања датотеке.
  Ако запис садржи грешку, у панелу се приказује њен опис, а после исправке
  извештај се поново појављује. За повратак на резултате из рада вратити
  плату на 2.000 EUR.
]
