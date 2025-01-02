# 24.25_Marrone

# LIFE DELFI: DEep Life Acoustic Finder

Progetto di rilevamento e analisi di sorgenti sonore subacquee, sviluppato come parte del Corso di Laboratorio di Meccatronica - Università Politecnica delle Marche.

## Descrizione

LIFE DELFI è un sistema progettato per rilevare, analizzare e localizzare sorgenti acustiche subacquee, come i suoni emessi dai delfini. Utilizzando una combinazione di idrofoni, un Raspberry Pi Zero 2W e algoritmi avanzati, il sistema consente di:

- Rilevare sorgenti sonore utilizzando l'ecolocalizzazione.
- Stimare la direzione e la distanza della sorgente sonora tramite la differenza temporale di arrivo (TDOA).
- Identificare le vocalizzazioni dei delfini tramite analisi del loro spettrogramma e reti neurali.
- Identificarsi come Preda o Predatore per allontanare o allontanarsi dai delfini

## Requisiti Hardware

- Raspberry Pi Zero 2W
- Scheda HiFiBerry DAC+ ADC Pro
- Idrofoni (funzionalità di trasmissione e ricezione)
- Preamplificatore
- Custodia impermeabile
- Alimentazione per funzionamento continuo

## Requisiti Software

Ambiente Operativo: 
- Raspbian OS Lite
- Supporto GPIO
- Framework ALSA

Liberie Python:
- Numpy
- Scipy

## Struttura repository

```
├── docs/
│   └── Deliverable1.xlsx
│   └── Deliverable2.pdf
│   └── Deliverable3.pdf
│   └── Deliverable4.pdf
│   └── Presentazione.pptx
│   └── Req_GANTT.pptx
│   └── manuale_utente.pdf
├── os/
│   └── delfi.iso
├── hardware/
│   ├── schemi/                     # Schemi elettronici e PCB
│   ├── idrofoni/                   # Dettagli e specifiche sugli idrofoni
├── software/
│   ├── cgi-bin/                    # Script bash per l'utilizzo del sistema di acqusizione e localizzazione
│   ├── Ecolocalizzazione/  
│       ├── Audio/                  # Audio per il testing della localizzazione
│       ├── direzione.py            # Script python per la localizzazione di una sorgente sonora
│   ├── jack-ring-socket-server/    # Socket Server per la registrazione stereo in tempo reale
│   ├── V_TFLite/                   # Socket Server per l'elaborazione del segnale audio
├── test/
│   ├── tc1/                        # Test di campionamento
│   ├── tc2/                        # Test di localizzazione
│   ├── tc3/                        # Test di impermeabilità
└── README.md                       # Descrizione del progetto
```

## Demo

È possibile testare lo script di localizzazione senza installare il sistema operativo. Per eseguire lo script è necessario avere `python3` installato. 
La funzione main ha bisogno di un parametro per eseguire la localizzazione, questo parametro deve essere un audio stereo in formato `wav`.
+ `<audio>`: Specifica il percorso dell'audio.
Il comando per l'utilizzo specificando un audio è il seguente:
```bash
python3 direzione.py '<immagine>'
```
Se non si desidera provare su specifici audio, nella cartella di progetto sono presenti degl'audio di prova.

### Esempio

Prima di tutto bisogna posizionarsi all'interno della cartella di progetto contenente lo script python:
```bash
cd software/Ecolocalizzazione
```
Di seguito è riportato il comando per testare lo script su un audio della cartella `Audio`:
```bash
python3 direzione.py 'Audio/0gradi.wav'
```

### Risultati

I risultati della localizzazione verranno mostrati direttamente nella riga di comando:
```
Il suono arriva esattamente dal centro (0-3 gradi)
```

## Installazione

Per l'installazione e l'utilizzo di questo sistema è necessario installare sul raspberry il file iso `delfi.iso` all'interno della cartella `os`. Per fare ciò è necessario installlare [Raspberry Pi Imager](https://www.raspberrypi.com/software/). Una volta installato sarà necessario inserire il dispositivo raspberry, il sistema operativo custom ed infine la sd card sulla quale andare ad installare il sistema operativo.

![imager]('image/imager.png')

Appena quest'ultimo verrà installato l'sd sarà pronta per essere inserita all'interno del raspberry.

## Utilizzo

Una volta avviato, viene generata una rete Wi-Fi `AIDD` accessibile tramite PC o telefono. Per l'utilizzo del sistema è disponibile un'interfaccia grafica all'indirizzo `10.0.0.1`.

![interfaccia]('image/home.png')

Dall'interfaccia è possibile accedere a tutte le funzionalità legate all'utilizzo del raspberry, come emissione, registrazione audio e del sistema di localizzazione. Le funzionalità principali sono: 

### AI Detector



### Audio Recording



### Audio Output



### Data Archive


## Contributors

| Contributor Name      | GitHub                                  |
|:----------------------|:----------------------------------------|
| ⭐ **Scotini Matteo**  | [Click here](https://github.com/) |
| ⭐ **De Ritis Riccardo**   | [Click here](https://github.com/RiccardoDR) |
| ⭐ **Iannotti Andrea**   | [Click here](https://github.com/) |
