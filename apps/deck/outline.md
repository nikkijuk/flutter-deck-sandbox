---
title: Building Better Decks
---

# Building Better Decks

Slides as code, with flutter_deck

## Arc42: Building block view: Levels 0-3

<!-- slide: split -->

![bb overview](assets/bb_hierarchy.png) 

"The building block view shows the static decomposition of the system 
into building blocks (modules, components, subsystems, classes, interfaces, 
packages, libraries, frameworks, layers, partitions, tiers, functions, macros, 
operations, data structures, …) as well as their dependencies (relationships, associations, …)" 
- arc42.org

## Arc42: Building block view: Level 0

<!-- slide: split -->

![bb level 0](assets/bb_level_0.png) 

Level 0 describes overall context where system is used. 
Integrations to other systems, clients and users of system put the system in scope.

## Arc42: Building block view: Level 1

<!-- slide: split -->

![bb level 1](assets/bb_level_1.png) 

Level 1 describes the system's main components and general structure of system.
Subsystems are described and can be broken down to components in lower levels.
Examples: Administrative app, eCommerce app, Product catalog backend, Shipping batch processing, etc.

Level 1 subsystems A and B are refined in level 3.

## Arc42: Building block view: Level 2

<!-- slide: split -->

![bb level 2](assets/bb_level_2.png) 

Level 2 describes the subsystems components internal structure and behavior.
Components and connections define possible interactions of modules.
Examples: Products listing feature, Products repository, Credit rating service, etc.

Level 2 modules A1, A2, A3 and B1, B2 are refined in level 3 if required.

## Arc42: Building block view: Level 3

<!-- slide: split -->

![bb level 3](assets/bb_level_3.png)

Level 3 describes the components interfaces, implementation logic, models and data structures.
In real world level 3 is hardly ever used, except for risky and complex parts of system. 
AI and spec driven development might require defining level 3 to limit architecture drift.

Example: Internal implementation of Lakos. 
Lakos is generator, which creates static structure descriptions from import definitions. 
https://pub.dev/packages/lakos

## Why slides as code?

<!-- steps: reveal -->

- Version control your entire talk
- Reuse widgets and live demos
- One framework, every platform

## 100%

Flutter, all the way down

## In their words

> The best presentation tool is the one you never fight.
> — A tired conference speaker

## Show me the code

```dart
FlutterDeckApp(
  slides: [const TitleSlide()],
);
```

## Thanks!

<!-- slide: split -->

![Jukka & Niklas](assets/generalist_programmer.png) Questions?