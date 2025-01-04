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

È possibile testare il modulo di localizzazione senza la necessità di installare il SO custom.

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
Se non si dispone di un file audio personalizzato, nella directory `Audio/` sono presenti file di esempio per il testing.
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

## Utilizzo utente

All'avvio, il sistema crea automaticamente una rete Wi-Fi denominata `AIDD`, accessibile tramite PC o smartphone. Per accedervi sarà necessario inserire la password `delfi2024`. L'interfaccia grafica è disponibile all'indirizzo:
```
http://10.0.0.1
```

Dall'interfaccia è possibile accedere a tutte le funzionalità legate all'utilizzo del raspberry, come emissione, registrazione audio, sistema di localizzazione in tempo reale, visualizzazione dei risultati e delle registrazioni e spegnimento del dispositivo.

![interfaccia](https://github.com/LabMACS/24.25_Marrone/blob/main/image/interfaccia.png)

Le funzionalità implementate sono: 

### AI Detector

**Acquisizione audio**
Il task utilizza il JACK Audio Connection Kit per interfacciarsi con l'hardware audio, garantendo una connessione stabile e di alta qualità. I dati acquisiti vengono gestiti tramite un buffer circolare, una struttura ottimizzata per la memorizzazione e l'elaborazione dei segnali in tempo reale. Ogni blocco del buffer contiene dati audio interlacciati, pronti per essere elaborati o trasmessi.

**Elaborazione e Trasferimento dei Dati**
Una volta avviato il server, i dati audio vengono trasmessi attraverso una connessione socket TCP. Un client remoto, sviluppato in Python, riceve questi dati e li decodifica in due canali separati (sinistro e destro). I segnali audio vengono poi suddivisi in blocchi temporali di 0,6 secondi per consentire una gestione più efficiente.
Grazie a un approccio multithreading, ogni blocco viene ulteriormente suddiviso in segmenti di 0,2 secondi. Questo consente un'elaborazione ottimizzata e la generazione di spettrogrammi, ossia rappresentazioni visive del segnale audio nel dominio delle frequenze. Gli spettrogrammi vengono ridimensionati e convertiti in immagini in scala di grigi per l'integrazione con un modello di inferenza.

**Inferenza Basata su TensorFlow Lite**
Ogni spettrogramma generato viene inviato a un modello TensorFlow Lite pre-addestrato per eseguire una classificazione. L'inferenza viene eseguita simultaneamente su tre client paralleli, garantendo un'elaborazione rapida ed efficiente. Il sistema restituisce quindi una previsione basata sull'analisi del modello, che viene inviata al client principale, dove vengono combinate effettuando una media. Se il valore medio delle previsioni è maggiore di 0,5, il sistema attiva una funzionalità avanzata di *localizzazione del suono*. La direzione calcolata viene utilizzata per emettere un segnale audio verso la posizione rilevata. Inoltre, il risultato della localizzazione viene convertito in un formato JSON e trasmesso a un secondo dispositivo tramite un protocollo `UART`.

### Audio Recording

Questo task consente di registrare un audio della durata di 2 secondi, analizzarlo nei successivi 4 secondi e ripetere il processo in un ciclo continuo. Durante l'elaborazione, il sistema analizza i dati provenienti dai due canali di registrazione per calcolare l'orientamento della sorgente acustica principale. Questo avviene tramite una cross-correlazione dei rispettivi spettrogrammi, che permette di determinare il Time Difference of Arrival (TDOA), ovvero il ritardo temporale tra i segnali dei due canali.

### Audio Output

Questa funzionalità consente di emettere un audio della durata di 30 secondi, denominato `orca_finale.wav`, che simula il verso di un'orca. Il sistema di emissione è di tipo stereo e viene gestito direttamente da un dispositivo Raspberry. Sebbene il suono venga trasmesso da entrambi i canali di emissione, l'integrazione di due relè consente di controllare i canali in modo indipendente o simultaneo, a seconda delle esigenze operative.

### Data Archive

Questa funzionalità consente di visualizzare tutti i file audio utilizzati durante l'elaborazione, organizzandoli in due sezioni distinte:
1. Sezione di Registrazione: dedicata ai file audio acquisiti dal sistema di registrazione ed include un file di testo associato che registra la direzione della sorgente acustica calcolata per ciascun file audio presente.
2. Sottosezione di Detection: dedicata ai file elaborati dal sistema di rilevamento ed include un file di testo associato che specifica la validità della rilevazione effettuata per ogni file audio.

## Utilizzo utente esperto

All'avvio del sistema una volta connessi alla Wi-Fi `AIDD`, è possibile accedere al raspbberry tramite `ssh` con il seguente comando:
```bash
ssh pi@10.0.0.1
```
La password da inserire sarà `raspberry`. Una volta fatto ciò saremo all'interno del raspberry dove sarà possibile visualizzare e modificare i file relativi a tutte le funzionalità del sistema.
Anche da qui sarà possibile avviare le varie funzionalità del sosftware. Bisogna prima di tutto recarsi all'interno della cartella `cgi-bin` dove sono presenti tutti gli script che vengono eseguite dietro l'interfaccia.
```bash
cd /var/www/cgi-bin
```
All'interno di questa cartella troveremo tutte le funzionalità dell'applicativo. Per eseguire una di queste funzionalità:
```bash
./<nome_funzione>
```

Per la modifica degli script ci sono 2 modi principali.
- Tramite il comando `sudo nano` è possibile andare a modificare il codice di uno script direttamente all'interno del terminale. Esempio:
```bash
sudo nano /var/www/cgi-bin/<nome_funzione>
```
- Tramite il comando `scp` invece è possibile andare ad inserire o sovrascrivere uno script all'interno di una specifica cartella. Questo comando va eseguito sul proprio pc e non all'interno del raspberry, ma bisogna essere comunque connessi alla Wi-Fi `AIDD`. Esempio:
```bash
scp '<percorso_script_locale>' pi@10.0.0.1:'<percorso_script_da_sovrascrivere>'
```

### Risultati

I risultati si trovano all'interno della cartella `/home/pi/data`.
Per quanto riguarda i log vengono salvati in formato `.log` sia per il task di `Audio Recording` sia per il task di `AI Detector`.
Per quanto riguarda invece i file audio vengono salvati nel formato `.wav`. Quelli relativi al task `Audio Recording` sono salvati all'interno della cartella `/home/pi/data` mentre quelli relativi al task `AI Detector` sono salvati dentro la cartella `/home/pi/data/Detections`.
Per la visualizzazione dei risultati, questa avviene tramite il comando `sudo nano` che consente di visualizzare il contenuto di un file. Esempio:
```bash
sudo nano /home/pi/data/direzione.log
```
Un metodo alternativo che consente la visualizzazione in tempo reale dei risultati è con l'utilizzo di un secondo dispositivo tramite comunicazione `UART`. Procediemnto:
1. Effettuare i collegamenti previsti per la comunicazione `UART`.
2. Installare `python3` sul dispositivo con il comando:
```bash
sudo apt update
sudo apt upgrade
sudo apt install python3 python3-pip
```
Per la verifica dell'installazione eseguire il comando:
```bash
python3 -V
```
3. Copiare lo script `UART.py` all'interno del dispositivo, posizionarsi all'interno della cartella ed eseguirlo:
```bash
python3 UART.py
```
In questo modo ogni volta che un risultato sarà disponibile verrà inviato tramite comunicazione `UART` al secondo dispositivo e visualizzato in formato `json`.

## Contributors

| Contributor Name      | GitHub                                  |
|:----------------------|:----------------------------------------|
| ⭐ **Scotini Matteo**  | [Click here](https://github.com/) |
| ⭐ **De Ritis Riccardo**   | [Click here](https://github.com/RiccardoDR) |
| ⭐ **Iannotti Andrea**   | [Click here](https://github.com/) |
