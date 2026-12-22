<div align="right">

**English** · [Bahasa Indonesia](README.id.md)

</div>

# Melodify: music streaming and discovery app

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](#tech-stack)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](#tech-stack)
[![GetX](https://img.shields.io/badge/GetX-8A2BE2?style=flat-square)](#tech-stack)

Melodify is a large music app interface with more than forty pages. It covers charts and weekly discovery, mood stations, albums and artists, a player with equaliser and driver mode, yearly Wrapped statistics, friends' activity, podcasts and a premium hub.

**Product form:** a mobile app for Android and iOS. Audio plays through just_audio, while catalogue and statistics use sample data.

## Table of contents

- [Background](#background)
- [Features](#features)
- [Architecture](#architecture)
- [Tech stack](#tech-stack)
- [Testing](#testing)
- [Status](#status)
- [Getting started](#getting-started)
- [Author](#author)

## Background

Many music players stop at a song list. This project explores what a full streaming product looks like, with discovery, personal analytics and social features, and organises it with GetX controllers and get_it.

## Features

**Discovery**
- Top charts, Discovery Weekly and new releases.
- Mood stations such as focus, workout, sleep and party.

**Library and player**
- Albums, artists, all songs and downloads.
- Player with equaliser, Behind the Song and driver mode.

**Insights and social**
- Melodify Wrapped, top artists and listening history.
- Friends' activity, friend profiles and shared playlists.

**Extras**
- Podcasts, premium plans and a theme store.

## Architecture

```mermaid
flowchart LR
    U["User"] --> S["Flutter pages"]
    S --> C["GetX controllers<br/>get_it services"]
    C --> A["Audio service<br/>just_audio, audio_service"]
    C --> D["Sample catalogue and stats"]
```

## Tech stack

| Layer | Technology |
| --- | --- |
| Language and framework | Flutter, Dart (SDK `^3.8.0`) |
| State management | GetX |
| Dependency injection | get_it |
| Interface | cached_network_image |
| Media | audio_service, just_audio |

## Testing

No project tests yet. The only test is the counter test that `flutter create` generates, and it does not match this app.

## Status

A UI and product study for portfolio use. Catalogue, statistics and social data are samples; there is no streaming back end or accounts.

## Getting started

### Requirements

- Flutter 3.32 or a later 3.x release (Dart SDK `^3.8.0`)

### Run

```bash
git clone https://github.com/Rizky28eka/melodify.git
cd melodify
flutter pub get
flutter run
```

## Author

**Rizky Eka Haryadi**  
[GitHub](https://github.com/Rizky28eka) · [LinkedIn](https://www.linkedin.com/in/rizky28eka/) · [Portfolio](https://heyeka.io)
