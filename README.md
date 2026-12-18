# Setup

## Tools

Melos

- https://melos.invertase.dev/

## Libraries

Flutter_deck

- -	https://flutterdeck.dev/

## Directories

This monorepo follows structure proposed at melos documentation

https://melos.invertase.dev/getting-started

```
my_project
├── apps
│   ├── apps_1
│   └── apps_2
├── packages
│   ├── package_1
│   └── package_2
├── pubspec.yaml
└── README.md
```

## Workspace

### Create empty directories

```bash
mkdir apps
mkdir packages
```

### Create empty pubspec.yaml

```yaml
name: flutter_deck_sandbox
publish_to: none

environment:
  sdk: ^3.14.0

workspace:
  #- apps/*
  #- packages/*

dev_dependencies:
```

### Create README.md

```
Add documentation here
```


## Presentation

### Create empty project

```bash
mkdir apps/deck
```

### Create outline.md

This file contains presentation

```
---
title: Exampe slides
---

# All markdown

But can contain code, images, etc..
```

see example from: https://flutterdeck.dev/ai/authoring-from-markdown/

## Install skills

### Install skill to create presentation from outline

```bash
npx skills add mkobuolys/flutter_deck --skill flutter-deck-author
```

## Install tools

```bash
dart pub global activate melos
```
