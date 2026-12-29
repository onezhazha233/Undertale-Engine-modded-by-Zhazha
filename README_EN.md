[中文](README.md) | [English](README_EN.md)

# UTE Modded by Zhazha

A deeply modified Undertale fangame development template based on the **Undertale Engine**.

<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/a6a3962c-a5a1-4605-98a7-7e12d93a907f" />
<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/6ea62551-7c37-4dfa-a2eb-b7d7fba546d6" />

## What is this?

**UTE Modded by Zhazha** is a modified version of the Undertale Engine developed by **TML**.

This project extends and rewrites multiple core systems based on the original UTE, providing a more complete development foundation for creating Undertale fangames using **GameMaker Studio 2**.

The project focuses on expanding systems such as the battle board, blue soul, platform, dialogue, cutscene events, shop, save system, localization, and debugger.

## Features

### Battle System

* Custom-shaped battle boards
* Blue soul
* `global.is_moving` soul movement state detection
* KR follows Undertale's battle timing, with basic hits and stacking based on Bad Time Simulator. Frame counts below assume 60 FPS.
  * Regular bones and blasters use `BATTLE_KR_TYPE.NORMAL` and share a two-frame cooldown. See `battle_bullet_test_kr` for `dmg`, `kr`, and `kr_group`. Set the initial `kr` to 6 for a typical bone or 10 for a typical blast. After the first successful hit, values of 3 or more drop to 2 for the rest of that projectile's lifetime.
  * KR caps at 40 and cannot drain the last HP. At 40, 30–39, 20–29, 10–19, and 1–9 KR, the base intervals are 2, 4, 10, 30, and 60 frames. Each tick removes 1 HP and 1 KR. Healing only restores HP. An HP change skips the current drain check while the timer keeps running.
  * At 90, 120, or 150 total INV, the battle clock extends an active cooldown every 10, 8, or 6 frames, respectively. Each drain check has a 1/2, 2/3, or 100% chance of using the longer interval.
  * Both menu bones leave at least 1 HP. A regular menu bone adds 1 KR if HP was at least 60 before the hit. Bottom menu bones add no KR.
* Random battle menu text
* Enemy position detection
* Better multi-enemy battle support

<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/ce9e785e-b5b4-432d-8c4f-adc0027280dc" />

### Dialogue & Text

* New text_typer system
* Text rotation
* Text alignment
* Improved `char` system
* Overworld dialogue box
* Built-in Skeleton Brothers font support

<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/2158f515-7a85-4b8d-8d63-b6a3d7000650" />
<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/9f4e413d-9c1f-43d9-8ceb-756c70dcd4cd" />

### Overworld & Events

* Cutscene event system
* Prompt system
* Improved player movement

<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/a826c48d-cd22-4f81-a5e5-8ccc48c297a5" />
<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/bde2bc77-72cb-4096-b9ac-4ab75bc8b510" />

### Shop, Save & Localization

* Shop system
* Rewritten localization system
* Rewritten save system
* Better readability and extensibility

<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/345a7f62-9617-4017-b66b-9639b64c6011" />

### Development Tools

* Built-in Debugger
* Room switching
* Debug information

Hold **Tab + H** to view the Debugger usage instructions in the engine output window or console.

<img width="1280" height="960" alt="Sprite-0012" src="https://github.com/user-attachments/assets/338f09a3-c8ff-44c8-978f-82232bf2b6ae" />
<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/c6e9f63b-a903-4aa5-99fc-e22259f476c1" />

## Examples

The project includes multiple test rooms and feature examples to demonstrate how each system works.

These examples can also serve as references when creating Undertale fangames.

<img width="1280" height="960" alt="image" src="https://github.com/user-attachments/assets/97e6cc9b-9153-4bbc-8c24-049f25449fc3" />
<img width="960" height="540" alt="Sprite-0009" src="https://github.com/user-attachments/assets/3fa56e73-221f-4be9-b560-ba10aeb81bc2" />

## Getting Started

The basic usage of this project is similar to the original Undertale Engine.

Due to the extensive modifications made to this project, **it cannot be migrated to other projects via YYMPS or similar methods**.

Please download this project directly and develop on top of it.

## Known Issues

The project version is still 2.3.7.606

There are currently no known critical issues.

Since the project has not been fully tested, other issues may be discovered in the future.

If you find a bug, please report it via GitHub Issues.

## Credits

* **TML** — Original author of the Undertale Engine and GMU series-related features
* **VMSIOnGithub** — New irregular battle box system
* **Kite95** — Shop, localization, and debugger systems
* **Sanesss et al.** — Testing and feedback on older versions
* **Zhazha** — Project integration, modifications, and feature development
