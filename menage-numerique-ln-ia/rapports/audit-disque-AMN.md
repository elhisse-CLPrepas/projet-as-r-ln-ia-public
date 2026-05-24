# Rapport d audit disque AMN

Projet : Projet-As-R  
Module : AMN - Etape zero  
Etape : AMN-02 - Premier audit en mode observation uniquement  
Date : 2026-05-23  
Statut : audit realise sans suppression

## 1. Perimetre analyse

- dossier analyse : `C:\Users\Utilisateur\Downloads`
- mode : observation uniquement
- objectif : soulager le disque `C:` en reperant les fichiers anciens, lourds, archives et installateurs
- contexte : une partie des anciens fichiers a deja ete deplacee vers `D:`

## 2. Etat des disques

| Disque | Espace utilise | Espace libre | Lecture AMN |
|---|---:|---:|---|
| `C:` | 244,5 Go | 35,3 Go | a soulager prudemment |
| `D:` | 91,3 Go | 104,5 Go | peut servir d espace de transfert ou archive temporaire |

## 3. Regles de securite

- aucune suppression directe ;
- aucun deplacement automatique ;
- pas d analyse globale de `C:\` ;
- pas d analyse des dossiers systeme ;
- rapport avant decision ;
- transfert possible vers `D:` ou disque externe seulement apres validation humaine.

## 4. Synthese

| Indicateur | Valeur |
|---|---:|
| Nombre total de fichiers analyses | 2843 |
| Taille totale estimee de `Downloads` | 6,0 Go |
| Nombre de fichiers de plus de 100 Mo | 12 |
| Taille des fichiers anciens avant 2025 | 486,1 Mo |
| Nombre de dossiers directs reperes | 5 |
| Nombre d elements exportes dans le CSV d audit | 80 |

## 5. Extensions dominantes

| Extension | Nombre |
|---|---:|
| `.pdf` | 813 |
| `.docx` | 637 |
| `.zip` | 324 |
| `.png` | 278 |
| `.html` | 240 |
| `.md` | 110 |
| `.txt` | 100 |
| `.json` | 41 |
| `.exe` | 22 |

Lecture :

Le dossier `Downloads` contient surtout des documents, des archives de projets, des images et des installateurs. Ce n est pas un dossier systeme. Il est donc adapte a un premier menage prudent.

## 6. Fichiers lourds reperes

| Chemin | Taille | Extension | Decision proposee |
|---|---:|---|---|
| `C:\Users\Utilisateur\Downloads\LibreOffice_25.8.4_Win_x86-64.msi` | 348,2 Mo | `.msi` | verifier, puis archiver ou deplacer si l installation est terminee |
| `C:\Users\Utilisateur\Downloads\wps_download\...\setup_XA_mui_Free.exe...` | 243,4 Mo | `.exe` | verifier le dossier `wps_download` |
| `C:\Users\Utilisateur\Downloads\GitHubDesktopSetup-x64 (1).exe` | 181,2 Mo | `.exe` | doublon probable, verifier avant quarantaine |
| `C:\Users\Utilisateur\Downloads\GitHubDesktopSetup-x64.exe` | 181,2 Mo | `.exe` | garder une seule copie si utile |
| `C:\Users\Utilisateur\Downloads\Canva Setup 1.118.0.exe` | 180,2 Mo | `.exe` | verifier, probablement installateur ancien |
| `C:\Users\Utilisateur\Downloads\CursorUserSetup-x64-3.5.17.exe` | 176,9 Mo | `.exe` | verifier, doublon/version recente possible |
| `C:\Users\Utilisateur\Downloads\CursorUserSetup-x64-3.5.17 (1).exe` | 176,9 Mo | `.exe` | doublon probable, verifier avant quarantaine |
| `C:\Users\Utilisateur\Downloads\CursorUserSetup-x64-3.4.20.exe` | 173,7 Mo | `.exe` | ancienne version probable |
| `C:\Users\Utilisateur\Downloads\xampp-windows-x64-8.2.12-0-VS16-installer.exe` | 150,3 Mo | `.exe` | verifier utilite locale |
| `C:\Users\Utilisateur\Downloads\ZoomInstallerFull.exe` | 144,0 Mo | `.exe` | verifier, installateur probablement retelechargeable |
| `C:\Users\Utilisateur\Downloads\club-tir-maroc-v2 (1).zip` | 106,3 Mo | `.zip` | doublon probable, verifier |
| `C:\Users\Utilisateur\Downloads\club-tir-maroc-v2.zip` | 106,3 Mo | `.zip` | garder la version utile |

Le fichier CSV complet est ici :

`menage-numerique-ln-ia/rapports/audit-disque-AMN.csv`

## 7. Dossiers lourds reperes

| Chemin | Taille estimee | Commentaire |
|---|---:|---|
| `C:\Users\Utilisateur\Downloads\SAMI 2024-2025` | 385,1 Mo | dossier de contenu a verifier avant archive |
| `C:\Users\Utilisateur\Downloads\wps_download` | 243,4 Mo | contient un gros installateur |
| `C:\Users\Utilisateur\Downloads\ndsu-win-1_50_0-ea34_2` | 13,2 Mo | ancien dossier 2024 |
| `C:\Users\Utilisateur\Downloads\media` | 12,7 Mo | faible priorite |
| `C:\Users\Utilisateur\Downloads\EB_Garamond` | 6,7 Mo | faible priorite |

## 8. Elements a verifier en priorite

| Element | Raison | Action prudente |
|---|---|---|
| Installateurs `.exe` et `.msi` | lourds, souvent retelechargeables | verifier puis archiver sur `D:` ou disque externe |
| Archives `.zip`, `.rar`, `.7z` | nombreuses, possibles versions anciennes | comparer les noms et dates avant transfert |
| Doublons apparents avec `(1)` | doublon probable mais non prouve par hash | detection de doublons avant decision |
| Dossier `SAMI 2024-2025` | plus gros dossier direct | verifier valeur pedagogique ou projet |
| Fichiers avant 2025 | anciens | archiver si non actifs |

## 9. Decision AMN

Ce rapport ne recommande aucune suppression immediate.

Decision recommandee :

1. creer une archive de transfert sur `D:` ou disque externe ;
2. verifier les installateurs et archives lourdes ;
3. lancer une detection de doublons sur les fichiers clairement repetes ;
4. deplacer seulement apres validation humaine ;
5. conserver un journal de transfert.

Structure conseillee sur `D:` ou disque externe :

```text
ARCHIVE-LN-IA-2026/
|-- 01-a-verifier/
|-- 02-archives-projets/
|-- 03-installateurs-anciens/
|-- 04-documents-pedagogiques/
|-- 05-doublons-presumes/
`-- journal-transfert-AMN.md
```

## 10. Conclusion

L audit confirme que `Downloads` est un bon premier perimetre de nettoyage.

Gain potentiel rapide : les installateurs et archives lourdes representent plusieurs Go de fichiers a verifier.

Aucune action destructive n est autorisee a partir de ce rapport seul.

Prochaine etape :

`AMN-03 - Preparer le transfert controle vers D: ou disque externe`
