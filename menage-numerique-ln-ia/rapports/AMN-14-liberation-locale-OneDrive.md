# AMN-14 - Liberation locale OneDrive via option officielle

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24

## Objectif

Reduire l occupation locale de OneDrive sans supprimer les fichiers du cloud.

La methode retenue est l equivalent systeme de :

`Liberer de l espace`

## Cibles traitees

- `C:\Users\Utilisateur\OneDrive\Bureau`
- `C:\Users\Utilisateur\OneDrive\Documents`

Ces deux dossiers representaient les zones principales :

| Dossier | Fichiers | Volume logique |
|---|---:|---:|
| `OneDrive\Bureau` | 2075 | 1,97 Gio |
| `OneDrive\Documents` | 1969 | 1,72 Gio |

## Commande appliquee

```powershell
attrib +U -P "C:\Users\Utilisateur\OneDrive\Bureau\*" /S /D
attrib +U -P "C:\Users\Utilisateur\OneDrive\Documents\*" /S /D
```

Interpretation :

- `+U` : demande un etat non epingle localement ;
- `-P` : retire l etat "toujours conserver sur cet appareil" ;
- ce n est pas une suppression.

## Resultat

| Indicateur | Valeur |
|---|---:|
| Suppressions locales | 0 |
| Dossiers OneDrive supprimes | 0 |
| Gain observe apres delai | environ 1,45 Gio |
| Fichiers avec attribut OneDrive modifie | majorite des fichiers observes |

## Observation

Le gain observe reste inferieur au volume logique du dossier.

Explication probable :

- une partie des fichiers etait deja en ligne uniquement ;
- certains fichiers OneDrive peuvent rester localement disponibles ;
- la liberation peut etre progressive, comme observe apres quelques minutes ;
- les tailles logiques ne correspondent pas toujours a l espace physique occupe sur le disque.

## Avertissement

Ne pas utiliser :

- `Supprimer`;
- `Remove-Item`;
- vidage manuel du dossier OneDrive ;
- suppression depuis le site web OneDrive.

## Conclusion

AMN-14 est termine.

La methode est sure : elle preserve le cloud et evite les suppressions manuelles.

Le gain disque est limite mais le principe est valide.

OneDrive reste a traiter comme archive cloud historique, pas comme dossier local ordinaire.
