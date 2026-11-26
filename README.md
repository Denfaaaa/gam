# Gamma Boost

Mod natif pour le launcher **Horizon** (Minecraft 26.3, réécriture Rust) : augmente la
luminosité au-delà des 100 % du réglage vidéo.

## Fonctions

* Touche **G** (remappable dans **Options > Contrôles**) pour activer/couper un boost de gamma **1500 %**.
* Réglage also disponible dans **Options > Mods > Gamma Boost**.
* Modifie uniquement `renderer.gamma` : `options.txt` n'est jamais écrit, votre luminosité
  configurée revient dès que le boost est coupé, et retirer le mod ne laisse aucune trace.
* Respecte la limite de Horizon sur les serveurs externes (`fullbright_held`) : luminosité
  normale sur les serveurs externes et en invité LAN ; actif en solo, monde LAN hébergé et
  Replay Studio.

## Compilation et installation

Le `.hmod` contient le code source Rust : le launcher Horizon le compile lui-même lors de
l'installation (mod natif, non sandboxé — lisez le code avant de compiler).

```sh
cargo horizon-mod check
horizon-launcher native-build . --instance "<instance>" --trust-native-code
```

Ou glissez `dist/gammaboost-1.0.1.hmod` dans la page **Mods** du launcher, puis
**Settings > Game > Native mods > Build**.

## Compatibilité

Épinglé à Horizon Nightly `2026-11-22`
(`f1bb66f353cf67f2aa4665293fc75c8d91186fc7`) et `horizon-mixins`
`e59da9094f0c2fdda6c627fe9eff22dec6a906f0`. Utilise uniquement les points d'accroche
officiels (hooks 1), donc il continue de compiler sur les versions suivantes tant que ces
hooks existent.

## Tests

```sh
cargo test
```

## Licence

MIT — voir LICENSE. Architecture et usage de l'API inspirés du mod natif open source
[horizon-gamma](https://github.com/qwinterxxx/horizon-gamma) (MIT).
