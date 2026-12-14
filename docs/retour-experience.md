# Retour d'expérience — Migration VMware ESXi vers Proxmox VE

## Contexte et objectif
Étudier une alternative open source à la virtualisation propriétaire et mettre en place une infrastructure hyperconvergée intégrant stockage distribué, sauvegarde et haute disponibilité.

## Démarche réalisée
1. Comparaison des solutions de virtualisation et sélection de Proxmox VE.
2. Installation de trois nœuds, création du cluster et intégration des hôtes.
3. Installation de Ceph, ajout de disques dédiés aux OSD et création du pool.
4. Intégration de Proxmox Backup Server.
5. Ajout du stockage ESXi dans Proxmox et import des machines virtuelles.
6. Configuration HA et mise en place de la supervision InfluxDB/Grafana.

## Difficultés et solutions
| Incident | Action documentée | Enseignement |
|---|---|---|
| Noms de nœuds identiques | Attribution de noms uniques | Préparer DNS et identité des hôtes avant le clustering |
| Seulement 14 Go disponibles sur ESXi | Extension via iSCSI | Inventorier la capacité source avant migration |
| Nœud indisponible | Redémarrage et réintégration avant reprise | Vérifier la santé du cluster avant import |
| Transfert lent | Réinstallation sur un stockage cible plus grand | Dimensionner le stockage et mesurer les transferts |
| Installation Ceph bloquée | Correction DNS et traitement des problèmes de paquets | Utiliser des dépôts authentifiés; ne pas contourner la vérification des signatures |
| Aucun disque OSD détecté | Ajout d'un disque dédié | Séparer stockage système et stockage Ceph |
| Basculement HA absent | Configuration manuelle des ressources HA | Tester la politique de reprise et le quorum |

## Résultats
Le rapport documente le cluster, le stockage Ceph, l'import de VM, les tests de sauvegarde et la configuration HA. L'amélioration de la vitesse de migration est qualitative; aucune mesure comparative chiffrée ni durée de coupure de production n'est revendiquée.

## Recommandations pour une migration future
Inventorier les dépendances, vérifier les sauvegardes restaurables, définir les critères de recette, migrer une VM pilote, valider réseau et services, puis organiser la bascule et le retour arrière. Ces recommandations ne constituent pas des résultats historiques.

## Périmètre
Synthèse anonymisée du rapport technique, chapitres 2 à 4. Aucun fichier propriétaire ni identifiant interne publié.
