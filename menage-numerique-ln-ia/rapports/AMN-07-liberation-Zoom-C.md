# AMN-07 - Liberation controlee des gros fichiers Zoom

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24

## Objectif

Liberer `C:` en supprimant localement les gros fichiers Zoom deja copies et verifies sur `E:`.

## Perimetre

Liste utilisee :

`rapports/liste-liberation-Zoom-C-AMN.csv`

Source :

`C:\Users\Utilisateur\Documents\Zoom`

Archive :

`E:\ARCHIVE-LN-IA-2026\06-zoom-a-archiver`

## Preuve avant liberation

| Controle | Resultat |
|---|---:|
| Fichiers candidats | 52 |
| Copies sur `E:` | 52 |
| Verifications SHA256 OK | 52 |
| Echecs SHA256 | 0 |
| Volume concerne | 13,3 Gio |

## Commande executee

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-C-AMN.ps1" -ListPath "menage-numerique-ln-ia\rapports\liste-liberation-Zoom-C-AMN.csv" -LogPath "menage-numerique-ln-ia\rapports\journal-liberation-Zoom-C-AMN.csv" -Execute
```

## Resultats

| Indicateur | Valeur |
|---|---:|
| Suppressions locales realisees | 52 |
| Sources encore presentes sur `C:` | 0 |
| Sources absentes de `C:` | 52 |
| Copies conservees sur `E:` | 52 |
| Volume conserve sur `E:` | 13,3 Gio |
| Espace libre `C:` apres liberation | environ 52,6 Gio |

## Fichiers de preuve

- `rapports/journal-liberation-Zoom-C-AMN.csv`
- `rapports/verification-copie-Zoom-E-AMN.csv`
- `rapports/liste-liberation-Zoom-C-AMN.csv`

## Conclusion

AMN-07 est termine.

Le processus est valide :

1. audit ;
2. copie vers `E:` ;
3. verification SHA256 ;
4. suppression locale controlee ;
5. journalisation.

## Prochaine etape

`AMN-08 - Audit prudent de C:\DEV\CLPrepas`

Raison :

`C:\DEV\CLPrepas` pese environ 7,0 Go et contient des projets, archives, outils portables et duplications probables.

Regle :

Ne pas supprimer de projet actif sans audit specifique.

## Regle ajoutee apres AMN-07

Le dossier `C:\Users\Utilisateur\Documents\Zoom` doit etre conserve.

Les trois derniers dossiers Zoom par date de nom doivent aussi etre conserves et exclus des suppressions automatiques futures.

Voir :

`rapports/regles-conservation-AMN.md`
