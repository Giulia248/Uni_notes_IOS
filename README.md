# Uni notes (iOS)

[English](#english) | [Italiano](#italiano)

## English

The iOS version of the [Uni notes website](https://giulia248.github.io/Uni_notes/). It does the same thing: the home screen lists the classes by year, a class screen shows its description and the index of its lessons, and a lesson screen shows the PDF of the notes.

The notes travel inside the app, so they open without a connection.

### Folder structure

| Path                      | Content                                                                 |
| ------------------------- | ----------------------------------------------------------------------- |
| `Uni_notes_IOS/App/`      | The app entry point and the app version                                  |
| `Uni_notes_IOS/Model/`    | The classes, lessons and the code that reads `Library.json`              |
| `Uni_notes_IOS/Views/`    | The screens: `Home`, `Course`, `Lesson`, and the pieces they share       |
| `Uni_notes_IOS/Resources/Library.json` | The list of classes and lessons — the file you edit          |
| `Uni_notes_IOS/Resources/PDFs/` | The PDF files of the notes                                         |
| `Uni_notes_IOS/Assets.xcassets/` | The app icon, the site icon and the colours of the three years    |

### Add a class

Open `Uni_notes_IOS/Resources/Library.json` and add a class inside the year you want:

```json
{
  "id": "basi_di_dati",
  "name": "Basi di dati",
  "detail": "Cluster Dati e Informazione",
  "overview": "A few lines describing the class.",
  "lessons": []
}
```

`id` must be different from every other class. `detail` is the small line under the name on the home screen, and `overview` is the longer text at the top of the class screen.

### Add a note

1. Drop the PDF into `Uni_notes_IOS/Resources/PDFs/`. Xcode picks it up on its own — there is nothing to tick in the project.
2. Add a lesson to that class in `Library.json`:

```json
{
  "id": "basi_di_dati_1_1",
  "number": "1.1",
  "title": "Modello relazionale",
  "summary": "Lezione 1.1",
  "pdf": "Modello relazionale"
}
```

`pdf` is the file name **without** `.pdf`, written exactly as the file is named. If it does not match, the lesson screen says the notes were not found instead of showing a blank page.

### Run the app

Open `Uni_notes_IOS.xcodeproj` in Xcode, pick an iPhone simulator and press Run (`Cmd+R`).

From the terminal:

```bash
xcodebuild -project Uni_notes_IOS.xcodeproj -scheme Uni_notes_IOS -destination 'platform=iOS Simulator,name=iPhone 17' build
```

### Version

The version shown at the bottom of the home screen comes from `MARKETING_VERSION` in the target's build settings, the way `js/version.js` works on the website. Change it there and it updates everywhere.

### Notes on the design

The look follows the website: squared paper background, serif titles, and one highlight colour per year (green, blue, purple). The app also has a dark version of each colour, so it is readable at night.

## Italiano

La versione iOS del [sito Uni notes](https://giulia248.github.io/Uni_notes/). Fa le stesse cose: la schermata principale elenca i corsi per anno, la schermata di un corso mostra la descrizione e l'indice delle lezioni, e la schermata di una lezione mostra il PDF degli appunti.

Gli appunti stanno dentro l'app, quindi si aprono anche senza connessione.

### Struttura delle cartelle

| Percorso                  | Contenuto                                                                |
| ------------------------- | ------------------------------------------------------------------------ |
| `Uni_notes_IOS/App/`      | L'avvio dell'app e la versione                                            |
| `Uni_notes_IOS/Model/`    | I corsi, le lezioni e il codice che legge `Library.json`                  |
| `Uni_notes_IOS/Views/`    | Le schermate: `Home`, `Course`, `Lesson`, e le parti in comune            |
| `Uni_notes_IOS/Resources/Library.json` | L'elenco dei corsi e delle lezioni — il file da modificare   |
| `Uni_notes_IOS/Resources/PDFs/` | I file PDF degli appunti                                            |
| `Uni_notes_IOS/Assets.xcassets/` | L'icona dell'app, l'icona del sito e i colori dei tre anni         |

### Aggiungere un corso

Apri `Uni_notes_IOS/Resources/Library.json` e aggiungi un corso dentro l'anno che vuoi:

```json
{
  "id": "basi_di_dati",
  "name": "Basi di dati",
  "detail": "Cluster Dati e Informazione",
  "overview": "Qualche riga che descrive il corso.",
  "lessons": []
}
```

`id` deve essere diverso da quello di ogni altro corso. `detail` è la riga piccola sotto il nome nella schermata principale, `overview` è il testo più lungo in cima alla schermata del corso.

### Aggiungere un appunto

1. Metti il PDF in `Uni_notes_IOS/Resources/PDFs/`. Xcode lo prende da solo, non c'è niente da spuntare nel progetto.
2. Aggiungi una lezione a quel corso in `Library.json`:

```json
{
  "id": "basi_di_dati_1_1",
  "number": "1.1",
  "title": "Modello relazionale",
  "summary": "Lezione 1.1",
  "pdf": "Modello relazionale"
}
```

`pdf` è il nome del file **senza** `.pdf`, scritto esattamente come si chiama il file. Se non coincide, la schermata della lezione dice che gli appunti non sono stati trovati invece di mostrare una pagina vuota.

### Eseguire l'app

Apri `Uni_notes_IOS.xcodeproj` in Xcode, scegli un simulatore iPhone e premi Run (`Cmd+R`).

Dal terminale:

```bash
xcodebuild -project Uni_notes_IOS.xcodeproj -scheme Uni_notes_IOS -destination 'platform=iOS Simulator,name=iPhone 17' build
```

### Versione

La versione mostrata in fondo alla schermata principale viene da `MARKETING_VERSION` nelle impostazioni del target, come fa `js/version.js` sul sito. Cambiala lì e si aggiorna ovunque.

### Note sulla grafica

L'aspetto segue il sito: sfondo a quadretti, titoli con il font serif e un colore di evidenziazione per ogni anno (verde, blu, viola). L'app ha anche una versione scura di ogni colore, così si legge bene di notte.
