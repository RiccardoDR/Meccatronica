# 24.25_Marrone

# LIFE DELFI: DEep Life Acoustic Finder

LIFE DELFI è un sistema avanzato di rilevamento, analisi e interazione con sorgenti acustiche subacquee, sviluppato come parte del Corso di Laboratorio di Meccatronica - Università Politecnica delle Marche.

## Indice

1. [Che cos'è LIFE DELFI](#che-cosè-life-delfi)
2. [Caratteristiche Principali](#caratteristiche-principali)
3. [Requisiti Hardware](#requisiti-hardware)
4. [Requisiti Software](#requisiti-software)
5. [Struttura Repository](#struttura-repository)
6. [Test](#test)
7. [Installazione](#installazione)
8. [Utilizzo Utente](#utilizzo-utente)
   - [AI Detector](#ai-detector)
   - [Audio Recording](#audio-recording)
   - [Audio Output](#audio-output)
   - [Data Archive](#data-archive)
9. [Utilizzo Utente Esperto](#utilizzo-utente-esperto)
10. [Contributors](#contributors)

## Che cos'è LIFE DELFI

LIFE DELFI nasce dall’esigenza di monitorare le attività acustiche marine, con particolare attenzione ai delfini. Il progetto integra componenti hardware a basso costo e algoritmi di elaborazione del segnale, permettendo:
- L’identificazione e la localizzazione di sorgenti sonore sottomarine (per esempio, i suoni emessi dai delfini).
- L’esecuzione di strategie di response (come l’emissione di suoni di predatori) per studiare comportamenti e interazioni.

## Caratteristiche Principali

1. **Localizzazione**\
Identificazione di sorgenti sonore subacquee grazie all’analisi della Differenza Temporale di Arrivo (TDOA), stima direzione di arrivo di un segnale sonoro.
3. **Classificazione Sonora**\
Gli algoritmi di Machine Learning (in particolare reti neurali e modelli TensorFlow Lite) identificano i suoni di delfini tra altri segnali sottomarini.
4. **Risposta Comportamentale**\
Integra la possibilità di emettere suoni di predatori (ad esempio, orche) per comprendere reazioni e comportamenti dei cetacei.
5. **Interfaccia User-Friendly**\
Include un’interfaccia grafica accessibile via Wi-Fi, dedicata a operatori e ricercatori con diverse competenze.

## Requisiti Hardware

- **Raspberry Pi Zero 2W**\
Un microcomputer economico e compatto, ideale per le applicazioni embedded.
- **Scheda HiFiBerry DAC+ ADC Pro**\
Permette di acquisire (ADC) e riprodurre (DAC) segnali audio di alta qualità.
- **Idrofoni**\
Sensori subacquei per la cattura dei segnali acustici.
- **Preamplificatore**\
Amplifica i deboli segnali in arrivo dagli idrofoni.
- **Custodia Impermeabile**\
Protegge i componenti elettronici dall’ambiente subacqueo (umidità, acqua).
- **Alimentazione Dedicata**\
Assicura un funzionamento stabile e continuo del sistema.

> Nota: Le specifiche complete dei componenti (idrofoni, amplificatori, schemi di collegamento, etc.) sono disponibili nella cartella hardware/ del repository.

## Requisiti Software

- Sistema Operativo: Raspbian OS Lite (o altra distribuzione compatibile con Raspberry Pi).
- Framework ALSA: Per la gestione dell’audio (input/output).
- Python 3:
  - NumPy: Per l’elaborazione numerica.
  - SciPy: Per l’analisi dei segnali.
  - TensorFlow Lite: Per la classificazione delle tracce audio.

## Struttura repository

```
│── docs/
│   ├── Deliverable1.xlsx           # Deliverable 1
│   ├── Deliverable2.pdf            # Deliverable 2
│   ├── Deliverable3.pdf            # Deliverable 3
│   ├── Deliverable4.pdf            # Deliverable 4
│   ├── Presentazione.pptx          # Presentazione del progetto
│   ├── Req_GANTT.pptx              # Requisiti e GANTT
│   ├── manuale_utente.pdf          # Manuale per l'utente
│   ├── manuale_operatore.pdf       # Manuale per l'utente operatore
│   ├── manuale_sviluppatore.pdf    # Manuale per l'utente sviluppatore
│   ├── documentazione.pdf          # Documentazione
│   ├── stato_dell_arte.pdf         # Relazione sullo stato dell'arte
├── image/
│   ├── imager.pdf                  # Raspberry Pi Imager
│   ├── interfaccia.pdf             # Interfaccia grafica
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
└── README.md                       # Documentazione del progetto
```

## Test

Sono disponibili diversi test per verificare il corretto funzionamento dei moduli di localizzazione, registrazione e analisi senza richiedere l’installazione del sistema operativo custom.

### Requisiti:

- `python3` installato sul sistema.
- File audio stereo in formato `.wav` come input per la localizzazione.

### Esempio di utilizzo

1. Posizionarsi nella directory del progetto:
   ```bash
   cd software/Ecolocalizzazione
   ```
   
2. Eseguire lo script `direzione.py` passando un file audio in input:
   ```bash
   python3 direzione.py '<percorso_audio>'
   ```
   
Se non si dispone di un file audio personalizzato, utilizzare quelli presenti nella cartella `Audio/` (es: `0gradi.wav`):
   ```bash
   python3 direzione.py 'Audio/0gradi.wav'
   ```

### Risultati

Il risultato della localizzazione sarà visualizzato nel terminale, ad esempio:
```java
Il suono arriva esattamente dal centro (0-3 gradi)
```

## Installazione

Per avviare il sistema con l’immagine custom, seguire questi passaggi:

1. **Download Immagine**\
Scaricare il file `delfi.iso.zip` dalla cartella `os/` all’interno del repository.
2. **Preparazione SD**\
Utilizzare [Raspberry Pi Imager](https://www.raspberrypi.com/software/) o un software equivalente.

    - Aprire **Raspberry Pi Imager**
    - Selezionare delfi.iso come sistema operativo.
    - Selezionare la SD card come destinazione.
    - Avviare la scrittura.
 
4. Avvio su Raspberry Pi\
Inserire la SD card nel Raspberry Pi e accendere il dispositivo. Il sistema si avvierà con l’immagine personalizzata.

![imager](https://github.com/LabMACS/24.25_Marrone/blob/main/image/imager.png)

Questa configurazione garantisce la corretta esecuzione delle funzionalità di registrazione, analisi e trasmissione dell’audio.

## Utilizzo utente

Dopo l’avvio del Raspberry Pi con l’immagine custom, verrà creata automaticamente una rete Wi-Fi denominata AIDD, accessibile tramite PC o smartphone (password: delfi2024). Una volta connessi, aprire il browser e navigare all’indirizzo:
```java
http://10.0.0.1
```
Da qui, si potranno utilizzare le principali funzionalità:
1. **Registrazione e Analisi in Tempo Reale**
2. **Localizzazione della Sorgente Sonora**
3. **Emissione Audio**
4. **Visualizzazione dei Risultati e Log**
5. **Spegnimento del Dispositivo**

![interfaccia](https://github.com/LabMACS/24.25_Marrone/blob/main/image/interfaccia.png)

Di seguito, alcune delle funzionalità disponibili tramite interfaccia:

### AI Detector

1. **Acquisizione Audio**
   - L’acquisizione avviene tramite `JACK Audio Connection Kit`.
   - I dati vengono gestiti da un buffer circolare che separa i canali (sinistro e destro).

2. **Elaborazione e Trasferimento**
   - I dati audio sono inviati via socket TCP a un client Python.
   - Il segnale viene suddiviso in blocchi di 0,6 secondi.
   - Ogni blocco viene segmentato ulteriormente in blocchi da 0,2 secondi per l’elaborazione multithreading.
   - Viene generata una spettrogramma per ogni blocco, convertito in scala di grigi.

3. **Inferenza (TensorFlow Lite)**
   - Ciascuno spettrogramma viene processato da un modello TFLite.
   - L’elaborazione avviene in parallelo su tre client.
   - Se la probabilità media di rilevazione supera 0,5, si attiva la localizzazione.
   - La direzione calcolata viene utilizzata per emettere un suono verso la sorgente rilevata.
   - I risultati sono inviati in formato JSON a un secondo dispositivo tramite `UART`.

### Audio Recording

- Registra 2 secondi di audio, elabora per 4 secondi, poi ripete il ciclo.
- Analizza i segnali di entrambi i canali per ricavare l’orientamento della sorgente usando la cross-correlazione dei loro spettrogrammi.
- Stima il TDOA (Time Difference of Arrival) per individuare la direzione del suono.

### Audio Output

- Emette un audio di 30 secondi denominato orca_finale.wav, che simula il verso di un’orca.
- L’emissione avviene in stereo, ma due relè permettono di controllare i canali in modo indipendente.
- Utile per studi comportamentali su animali marini, simulando la presenza di predatori.

### Data Archive

Organizza e visualizza i file audio in due aree:

1. **Sezione di Registrazione**
   - Elenco dei file .wav acquisiti.
   - File di testo associato che registra la direzione acustica calcolata.

2. **Sottosezione di Detection**
   - Contiene i file elaborati dal sistema di rilevamento.
   - File di testo che specifica la validità della rilevazione per ogni traccia audio.

## Utilizzo utente esperto

Per chi desidera andare oltre l’interfaccia grafica e lavorare da terminale:

1. **Connessione SSH**

   Una volta connessi alla rete AIDD, aprire il terminale e digitare:
    ```bash
    ssh pi@10.0.0.1
    ```
    
   > Password: `raspberry`.

2. **Avvio e Modifica Script**

    - Gli script che gestiscono l’interfaccia si trovano in `/var/www/cgi-bin`:
      ```bash
      cd /var/www/cgi-bin
      ```
    
    - Per eseguire uno script manualmente:
      ```bash
      ./<nome_script>
      ```
      
    - Per modificare uno script direttamente da terminale:
      ```bash
      sudo nano /var/www/cgi-bin/<nome_script>
      ```
      
    - Per caricare uno script dal PC locale al Raspberry, usare `scp` (da PC locale):
      ```bash
      scp '<percorso_script_locale>' pi@10.0.0.1:'<percorso_script_da_sovrascrivere>'
      ```

3. **Risultati e Log**
    - Log e file audio vengono salvati in `/home/pi/data`.
    - I task `Audio Recording` e `AI Detector` producono log in formato `.log` e audio in `.wav`.
    - I file del `AI Detector` sono in `/home/pi/data/Detections`

4. **Visualizzazione Risultati**

    - Si può usare sudo nano per leggere un file di log:
        ```bash
        sudo nano /home/pi/data/direzione.log
        ```
      
    - In alternativa, è possibile ricevere i risultati in *tempo reale* su un secondo dispositivo via `UART`.
        1. Collegare il dispositivo via UART.
         
        2. Installare python3 sul secondo dispositivo:
            ```bash
            sudo apt update
            sudo apt upgrade
            sudo apt install python3 python3-pip
            ```

        3. Avviare lo script `UART.py` sul dispositivo secondario:
            ```bash
            python3 UART.py
            ```

   In questo modo, ogni nuovo risultato verrà trasmesso in formato JSON tramite la porta seriale.

## Contributors

| Contributor Name      | GitHub                                  |
|:----------------------|:----------------------------------------|
| ⭐ **Scotini Matteo**  | [Click here](https://github.com/) |
| ⭐ **De Ritis Riccardo**   | [Click here](https://github.com/RiccardoDR) |
| ⭐ **Iannotti Andrea**   | [Click here](https://github.com/) |
