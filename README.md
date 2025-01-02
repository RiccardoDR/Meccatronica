# 24.25_Marrone

# LIFE DELFI: DEep Life Acoustic Finder

Progetto di rilevamento e analisi di sorgenti sonore subacquee, sviluppato come parte del Corso di Laboratorio di Meccatronica - Università Politecnica delle Marche.

## Descrizione

LIFE DELFI è un sistema avanzato per il monitoraggio delle sorgenti acustiche subacquee, con particolare attenzione ai suoni emessi dai delfini. Sfruttando un'architettura basata su hardware economico e algoritmi sofisticati, il sistema offre le seguenti funzionalità principali:

- Rilevamento acustico: Identificazione delle sorgenti sonore mediante ecolocalizzazione.
- Localizzazione: Calcolo della direzione e distanza della sorgente tramite la differenza temporale di arrivo (TDOA).
- Classificazione sonora: Identificazione delle vocalizzazioni dei delfini utilizzando analisi del segnale e reti neurali.
- Risposta comportamentale: Simulazione di un comportamento di predatore per interagire con i delfini.

## Requisiti Hardware

- Raspberry Pi Zero 2W: Un microcomputer compatto per l'elaborazione in tempo reale.
- Scheda HiFiBerry DAC+ ADC Pro: Per la registrazione e riproduzione audio di alta qualità.
- Idrofoni: Sensori subacquei per la cattura dei segnali acustici.
- Preamplificatore: Per amplificare i segnali in ingresso dagli idrofoni.
- Custodia impermeabile: Protezione per l'hardware in ambienti subacquei.
- Alimentazione dedicata: Per garantire un funzionamento continuo del sistema.

## Requisiti Software

- Sistema Operativo: Raspbian OS Lite.
- Framework ALSA: Per la gestione dell’audio.
- Python:
  - Numpy: Elaborazione numerica.
  - Scipy: Analisi dei segnali.

## Struttura repository

```
── docs/
│   ├── Deliverable1.xlsx           # Deliverable 1
│   ├── Deliverable2.pdf            # Deliverable 2
│   ├── Deliverable3.pdf            # Deliverable 3
│   ├── Deliverable4.pdf            # Deliverable 4
│   ├── Presentazione.pptx          # Presentazione del progetto
│   ├── Req_GANTT.pptx              # Requisiti e GANTT
│   ├── manuale_utente.pdf          # Manuale per l'utente finale
├── os/
│   ├── delfi.iso.zip               # Immagine compressa del sistema operativo custom
├── hardware/
│   ├── schemi/                     # Schemi elettronici e PCB
│   ├── idrofoni/                   # Specifiche tecniche sugli idrofoni
├── software/
│   ├── cgi-bin/                    # Script Bash per il controllo del sistema
│   ├── Ecolocalizzazione/          # Modulo per il rilevamento sonoro
│       ├── Audio/                  # Audio di test
│       ├── direzione.py            # Script per la localizzazione della sorgente
│   ├── jack-ring-socket-server/    # Server per la registrazione audio stereo
│   ├── V_TFLite/                   # Algoritmi di elaborazione del segnale
├── test/
│   ├── tc1/                        # Test di campionamento
│   ├── tc2/                        # Test di localizzazione
│   ├── tc3/                        # Test di impermeabilità
└── README.md                       # Documentazione del progetto
```

## Test

È possibile testare il modulo di localizzazione senza la necessità di installare il sistema operativo custom.

### Requisiti:

- `python3` installato sul sistema.
- File audio stereo in formato `.wav` come input per la localizzazione.

### Esempio di utilizzo

Posizionarsi nella directory del progetto:
```bash
cd software/Ecolocalizzazione
```
Per eseguire lo script direzione.py:
```bash
python3 direzione.py '<percorso_audio>'
```
Se non si dispone di un file audio personalizzato, nella directory Audio/ sono presenti file di esempio per il testing.
```bash
python3 direzione.py 'Audio/0gradi.wav'
```

### Risultati

Il risultato della localizzazione verrà visualizzato direttamente nel terminale, ad esempio:
```
Il suono arriva esattamente dal centro (0-3 gradi)
```

## Installazione

Per iniziare, è necessario scaricare il file delfi.iso, che rappresenta l'immagine del sistema operativo custom, dalla cartella os/ all'interno del repository del progetto. Successivamente, si utilizza il software [Raspberry Pi Imager](https://www.raspberrypi.com/software/), uno strumento gratuito e ufficiale, per trasferire questa immagine sulla scheda SD che verrà utilizzata nel Raspberry Pi.

La procedura si svolge in diversi passaggi. Prima di tutto, si apre il programma Raspberry Pi Imager e si seleziona il file delfi.iso come sistema operativo da scrivere. Poi si specifica la scheda SD come dispositivo di destinazione. Una volta confermate queste scelte, si avvia la scrittura dell'immagine sulla scheda. Al termine del processo, la scheda SD è pronta per essere inserita nel Raspberry Pi, consentendo così l'avvio del sistema operativo custom progettato appositamente per il progetto.

![imager](https://github.com/LabMACS/24.25_Marrone/blob/main/image/imager.png)

Questa configurazione è essenziale per il corretto funzionamento delle funzionalità del progetto, come la registrazione e l'analisi dei dati acustici.

## Utilizzo

All'avvio, il sistema crea una rete Wi-Fi denominata `AIDD`, accessibile tramite PC o smartphone. L'interfaccia grafica è disponibile all'indirizzo:
```
http://10.0.0.1
```

Dall'interfaccia è possibile accedere a tutte le funzionalità legate all'utilizzo del raspberry, come emissione, registrazione audio e del sistema di localizzazione. Le funzionalità principali sono: 

![interfaccia]('image/home.png')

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
