# Samsung ML-1640 — macOS Apple Silicon

Questo progetto fornisce un **pacchetto CUPS open-source** per collegare una stampante Samsung ML-1640 a macOS su Apple M1/M2/M3/M4.

> **Limitazione importante:** il ML-1640 usa il protocollo Samsung SPL e richiede un filtro compatibile con l'architettura ARM64. Non è possibile garantire una stampa reale senza un binario ARM64 certificato o testato sul modello specifico.

## Funzioni

- rilevamento automatico delle stampanti Samsung via USB
- creazione della coda CUPS con PPD
- controllo della configurazione CUPS
- disinstallazione pulita
- nessun driver proprietario Samsung incorporato

## Requisiti

- macOS 27.2.1 o successivo
- Apple Silicon M1/M2/M3/M4
- Samsung ML-1640 collegata via USB
- account amministratore
- Python 3 fornito da macOS

## Installazione

```bash
chmod +x install.sh uninstall.sh diagnose.sh
./install.sh
```

Lo script:

1. verifica macOS e Apple Silicon;
2. verifica i permessi amministratore;
3. rileva il dispositivo USB Samsung;
4. crea una configurazione CUPS temporanea;
5. stampa istruzioni per completare l'associazione.

Per usare la stampante con `lpadmin`, sostituire `URI` con quello rilevato da `lpinfo -v`.

## Diagnostica

```bash
./diagnose.sh
```

L'output utile è:

```text
lpstat -t
lpinfo -v
system_profiler SPUSBDataType
```

## Disinstallazione

```bash
./uninstall.sh
```

## Compatibilità

Non si tratta di un workaround garantito. Prima di distribuire una versione `.pkg`, il pacchetto deve essere testato con il ML-1640 collegato fisicamente. Per pubblicazione, aggiungere anche:

- PPD testato;
- filtro SPL ARM64;
- firma Apple Developer;
- notarizzazione;
- codice USB robusto;
- test su macOS 27.2.1.

## Licenza

MIT
