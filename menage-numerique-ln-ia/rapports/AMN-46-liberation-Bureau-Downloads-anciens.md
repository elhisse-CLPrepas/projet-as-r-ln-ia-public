# AMN-46 - Liberation anciens dossiers Bureau et Telechargements

Date : 2026-05-24

Objectif : poursuivre l'objectif de 150 Gio libres sur C: en archivant puis liberant les anciens dossiers du Bureau et les anciens fichiers de Telechargements.

## Perimetre retenu

Racines auditees :

`C:\Users\Utilisateur\Desktop`

`C:\Users\Utilisateur\Downloads`

Regle prudente appliquee :

- dossiers anciens clairement identifies sur le Bureau ;
- dossiers anciens dans Telechargements ;
- fichiers racine de `Downloads` dates avant mai 2026 ;
- exclusion des fichiers temporaires disparus ou inutiles pour le manifeste final : `desktop.ini` et fichiers `~$...`.

Liste candidate :

`menage-numerique-ln-ia\rapports\candidats-Bureau-Downloads-AMN46.csv`

## Image consultable sur D:

Destination :

`D:\ARCHIVE-C-LN-IA-2026\AMN-46-Bureau-Downloads-anciens`

Structure conservee :

- `Desktop\...`
- `Downloads\...`

Script :

`menage-numerique-ln-ia\scripts\archiver-liberer-Bureau-Downloads-AMN46.ps1`

## Copie et verification

Journal de copie :

`menage-numerique-ln-ia\rapports\journal-copie-Bureau-Downloads-AMN46.csv`

Resultat :

| Statut | Elements |
|---|---:|
| Copied | 1757 |
| Failed | 0 |

Total copie et verifie :

| Indicateur | Valeur |
|---|---:|
| Elements candidats | 1757 |
| Fichiers contenus | 10663 |
| Taille | 2,549 Gio |

## Liberation de C:

Journal de liberation :

`menage-numerique-ln-ia\rapports\journal-liberation-Bureau-Downloads-AMN46.csv`

Resultat :

| Statut | Elements |
|---|---:|
| Deleted | 1757 |
| Failed | 0 |

Verification post-liberation :

`menage-numerique-ln-ia\rapports\verification-post-liberation-Bureau-Downloads-AMN46.csv`

Image finale sur D: :

| Destination | Fichiers | Octets | Taille approx. |
|---|---:|---:|---:|
| `D:\ARCHIVE-C-LN-IA-2026\AMN-46-Bureau-Downloads-anciens` | 10663 | 2736966679 | 2,549 Gio |

## Etat restant Bureau / Telechargements

Apres liberation :

| Racine | Fichiers racine | Taille fichiers racine | Dossiers directs |
|---|---:|---:|---:|
| Desktop | 25 | 0,001 Gio | 4 |
| Downloads | 279 | 0,162 Gio | 1 |

Dossiers restants notables :

- `C:\Users\Utilisateur\Desktop\0001-Mai-2026` : 0,318 Gio, recent, conserve.
- `C:\Users\Utilisateur\Desktop\001 PHOTOS` : 0,025 Gio, conserve.
- `C:\Users\Utilisateur\Desktop\Dossiers Mutuelle-22-MAI-2026` : 0,018 Gio, conserve.
- `C:\Users\Utilisateur\Downloads\wps_download` : 0 Gio, conserve.

## Situation disque

| Moment | C: libre approx. | D: libre approx. |
|---|---:|---:|
| Avant AMN-46 | 133,52 Gio | 146,24 Gio |
| Apres AMN-46 | 136,08 Gio | 146,24 Gio |

Gain C: observe :

environ 2,56 Gio.

## Projection objectif 150 Gio

Objectif : 150 Gio libres sur C:

Etat actuel : 136,08 Gio libres.

Reste a gagner : environ 13,92 Gio.

## Conclusion

AMN-46 est valide : les anciens dossiers du Bureau et les anciens fichiers de Telechargements ont ete archives sur D:, verifies, puis liberes de C:.

Le palier suivant doit chercher un gain plus massif, car les dossiers Bureau/Telechargements restants sont maintenant modestes.
