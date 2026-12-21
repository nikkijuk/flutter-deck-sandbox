---
title: Building Better Decks
---

# Building Better Decks

Slides as code, with flutter_deck

## Genie

<!-- slide: split -->

![features and futures](assets/features_futures.png)

"The kinds of things that you do as a programmer to make sure that a program works by construction or that a certain class of bugs is simply not possible, genie doesn't have those tricks. So things that you used to be able to infer, trustworthiness that you used to be able to infer, you simply can't assume that that's true anymore."

"It used to take us a hundred people 10 years to get to this absolute zero state where we can't make any changes without breaking something else. And now with AI, I can do this in the privacy of my own office, one person, one week and I can make a complete mess."

"the challenge of software development is balancing the investment between the next set of features and the futures which determine what it is that you can implement next. With the genie involved, the whole thing ramps up. The timelines are shorter."

"There's a lot of things that you can do that moment between features that are going to add value to the project, because the economic value of a project is the sum of the features that it currently has and the futures, all the options for what it could do next."

- Kent Beck

## Arc42 overview

<!-- slide: split -->

![Arc42 overview](assets/arc42_overview.png)

arc42 section	How AI can use it
1. Introduction and Goals	Understand business goals, quality goals and constraints
2. Architecture Constraints	Respect technology choices and organizational restrictions
3. Context and Scope	Understand system boundaries and external dependencies
4. Solution Strategy	Follow fundamental architectural decisions
5. Building Block View	Generate code according to modules and responsibilities
6. Runtime View	Implement interactions and workflows
7. Deployment View	Generate infrastructure and deployment configurations
8. Crosscutting Concepts	Apply authentication, logging, error handling and other conventions
9. Architecture Decisions	Respect architectural decisions and their rationale
10. Quality Requirements	Generate appropriate quality-related tests
11. Risks and Technical Debt	Recognize limitations and avoid known problems
12. Glossary	Use consistent domain terminology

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