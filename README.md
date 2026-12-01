# Шаблон робіт ХНУРЕ в LaTeX (ДСТУ 3008:2015)

LaTeX-шаблон на базі **LuaLaTeX** для оформлення лабораторних, практичних, курсових та кваліфікаційних робіт студентів **ХНУРЕ** за стандартами **ДСТУ 3008:2015** і **ДСТУ 8302:2015**.

---

## 🚀 Швидкий старт

### Крок 1. Встановлення залежностей

#### 🐧 Linux / macOS

```sh
curl -fsSL https://raw.githubusercontent.com/NureKostiukDenis/latex-nure-template/main/install.sh | sh
```

#### 🪟 Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/NureKostiukDenis/latex-nure-template/main/install.ps1 | iex
```

> Потрібне ручне встановлення або видалення? Див. розділ [«Ручне встановлення та видалення залежностей»](#-ручне-встановлення-та-видалення-залежностей) внизу сторінки.

---

### Крок 2. Завантаження шаблону

Замініть `my-report` на бажану назву папки проєкту.

#### 🐧 Linux / macOS

```sh
curl -fsSL https://github.com/NureKostiukDenis/latex-nure-template/archive/refs/heads/template.tar.gz | tar -xz && mv latex-nure-template-template my-report
```

#### 🪟 Windows (PowerShell)

```powershell
iwr https://github.com/NureKostiukDenis/latex-nure-template/archive/refs/heads/template.zip -OutFile template.zip; Expand-Archive template.zip -DestinationPath .; Rename-Item latex-nure-template-template my-report; Remove-Item template.zip
```

#### Через Git

```sh
git clone -b template https://github.com/NureKostiukDenis/latex-nure-template.git my-report
cd my-report
```

---

### Крок 3. Заповнення документа

1. Відкрийте `title.tex` та заповніть метадані титульного аркуша:

```latex
\MakeTitlePage{
    MinistryName={Міністерство освіти і науки України},
    UniversityName={Харківський Національний Університет Радіоелектроніки},
    FacultyName={Факультет комп'ютерних наук},
    DepartmentName={Кафедра програмної інженерії},
    SicityOfWork={Харків},
    YearOfWork={2026},
    %%
    WorkTitle={Тема роботи},
    WorkType={Звіт з практичної роботи №1},
    Subject={з дисципліни "Назва дисципліни"},
    StudentName={Прізвище Ім'я По батькові},
    StudentSex={male},          % male — виконав, female — виконала
    StudentGroup={ІПЗ-26-3},
    StudentCourse={2},
    StudentSpeciality={121 "Інженерія програмного забезпечення"},
    %%
    SupervisorDegree={викладач},
    SupervisorDepartment={ПІ},
    SupervisorSex={male},       % male — перевірив, female — перевірила
    SupervisorName={Прізвище І. Б.}
}
```

2. Заповніть розділи звіту:
   - `introduction.tex` — вступ;
   - `body.tex` — основна частина (містить готові приклади заголовків, зображень, коду, таблиць і посилань);
   - `conclusion.tex` — висновки;
   - `bibliography.bib` — список використаних джерел.

---

### Крок 4. Збірка PDF

#### VS Code (рекомендовано)

1. Встановіть розширення **LaTeX Workshop**.
2. Відкрийте `main.tex`.
3. Натисніть `Ctrl+Alt+B` (або просто збережіть файл) — згенерується `main.pdf`.

#### Термінал (`latexmk`)

```sh
latexmk main.tex       # одноразова збірка
latexmk -pvc main.tex  # автоперезбірка при змінах
latexmk -c             # очищення тимчасових файлів
```

---

## 📁 Структура проєкту

| Файл / Папка                     | Призначення                                        |
| :------------------------------- | :------------------------------------------------- |
| `main.tex`                       | Головний файл документа (підключення розділів)     |
| `nure.cls`                       | Клас оформлення за ДСТУ 3008:2015                  |
| `title.tex`                      | Метадані та розмітка титульного аркуша             |
| `introduction.tex`               | Вступ                                              |
| `body.tex`                       | Основна частина з прикладами елементів             |
| `conclusion.tex`                 | Висновки                                           |
| `bibliography.tex`               | Виведення розділу «Перелік посилань»               |
| `bibliography.bib`               | База джерел (BibLaTeX / Biber)                     |
| `fonts/`                         | Шрифти `FreeSerif` (14pt)                          |
| `imgs/`                          | Зображення (PNG, JPG, PDF)                         |
| `.latexmkrc`                     | Конфігурація збірки для `latexmk`                  |
| `.vscode/`                       | Налаштування рецептів для VS Code (LaTeX Workshop) |
| [`install.sh`](install.sh)       | Скрипт встановлення залежностей (Linux)            |
| [`uninstall.sh`](uninstall.sh)   | Скрипт видалення залежностей (Linux)               |
| [`install.ps1`](install.ps1)     | Скрипт встановлення залежностей (Windows)          |
| [`uninstall.ps1`](uninstall.ps1) | Скрипт видалення залежностей (Windows)             |

---

## 🗺️ Roadmap

- [x] Адаптація рушія LuaLaTeX та підтримка локальних векторних шрифтів FreeSerif (14pt).
- [x] Автоматизація збірки через `.latexmkrc` та рецепти для VS Code (LaTeX Workshop).
- [x] Базове форматування заголовків розділів і підрозділів за ДСТУ 3008:2015 (`titlesec`).
- [x] Модуль генерації титульної сторінки з гнучкими метаданими (`title.tex`).
- [x] Списки: налаштування маркованих (тире) та нумерованих списків за ДСТУ.
- [x] Таблиці: багатосторінкові таблиці (`longtable` та `tabularray`), переноси й нумерація.
- [x] Зміст: точки-заповнювачі, відступи в `titletoc` та перенесення довгих назв.
- [x] Бібліографія: стилі ДСТУ 8302:2015 та Chicago.
- [ ] Розширений початковий шаблон `body.tex`.
- [ ] Тестування на Windows (MiKTeX / TeX Live).
- [ ] Адаптація шаблону для курсових робіт.
- [ ] Адаптація шаблону для дипломних робіт.

---

## 🔧 Ручне встановлення та видалення залежностей

### Linux

#### Arch Linux / Manjaro (`pacman`)

```bash
sudo pacman -S \
  texlive-basic \
  texlive-bin \
  texlive-binextra \
  texlive-latex \
  texlive-latexrecommended \
  texlive-latexextra \
  texlive-bibtexextra \
  texlive-luatex \
  texlive-langcyrillic \
  texlive-fontsrecommended \
  texlive-pictures \
  biber
```

#### Debian / Ubuntu / Linux Mint (`apt`)

```bash
sudo apt update
sudo apt install -y \
  texlive-latex-base \
  texlive-latex-recommended \
  texlive-latex-extra \
  texlive-bibtex-extra \
  texlive-luatex \
  texlive-lang-cyrillic \
  texlive-fonts-recommended \
  biber \
  latexmk
```

#### Fedora (`dnf`)

```bash
sudo dnf install -y \
  texlive-scheme-medium \
  texlive-collection-langcyrillic \
  texlive-biblatex \
  biber \
  latexmk
```

### Windows

#### MiKTeX (рекомендовано)

```powershell
winget install MiKTeX.MiKTeX
winget install StrawberryPerl.StrawberryPerl
```

Під час першого запуску MiKTeX увімкніть опцію **«Always install missing packages on-the-fly»**.

#### TeX Live

```powershell
winget install TUG.TeXLive
```

### Видалення залежностей

#### Linux / macOS

```sh
curl -fsSL https://raw.githubusercontent.com/NureKostiukDenis/latex-nure-template/main/uninstall.sh | sh
```

#### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/NureKostiukDenis/latex-nure-template/main/uninstall.ps1 | iex
```
