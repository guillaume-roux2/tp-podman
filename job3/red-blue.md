# Exercice Red/Blue — évasion de conteneur

## Red : évasion depuis un conteneur `--privileged` (en root)
Commande : `podman run --privileged` lancé par root.
Attaque : montage du disque de l'hôte (`mount /dev/sda1 /hote`).
Résultat : accès complet au système de la VM (lecture de `/etc/shadow`,
écriture d'un fichier dans `/root`). **Évasion réussie.**

## Blue 1 : même attaque en rootless
Résultat : disque invisible / montage refusé. Root dans le conteneur = gui
sur l'hôte, qui n'a aucun droit sur le disque. **Attaque bloquée.**

## Blue 2 : même attaque contre la configuration durcie
Options : `--cap-drop=ALL`, `--read-only`, `no-new-privileges`, sans `--privileged`.
Résultat : aucun disque visible, écriture et montage refusés. **Attaque bloquée.**

## Conclusion
`--privileged` + root = aucune isolation réelle. Le mode rootless limite
les dégâts même en cas d'erreur de configuration ; le durcissement
supprime les moyens d'attaque. Règle : ne jamais utiliser `--privileged`.
