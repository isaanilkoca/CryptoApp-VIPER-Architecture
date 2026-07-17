# CryptoViper - iOS (VIPER Architecture & Programmatic UI)

An advanced cryptocurrency monitoring application built for iOS using **Swift** and **UIKit**. This repository showcases a highly decoupled, modular implementation utilizing the industry-standard **VIPER (View-Interatcor-Presenter-Entity-Router)** architectural design pattern, built entirely with dynamic protocol structures and a programmatic layout approach.

## 🚀 Architectural Breakdown & Implementation

The application strictly enforces separation of concerns by isolating production logic into five explicit layers connected via dynamic protocols:

*   **View (Programmatic UI):** Formulated entirely through code using continuous layout bounds (`viewDidLayoutSubviews`). Conforms to `AnyView` and abstracts input telemetry away by passing user intent straight to the Presenter. Handles core interface updates strictly back on the main thread loop using asynchronous queues (`DispatchQueue.main.async`).
*   **Interactor (Business Logic & Networking):** Implements `AnyInteractor` to govern remote fetching flows. Deploys network sessions via `URLSession` backed by robust memory optimizations (`[weak self]` closures to block reference loops). Deserializes data streams dynamically into `Decodable` matrices before forwarding type-safe `Result` states to the Presenter.
*   **Presenter (Central Hub):** Conforms to `AnyPresenter`. Acts as the structural operational highway connecting input nodes (`View`), storage actions (`Interactor`), and transition pipelines (`Router`). Evaluates functional result states (`.success` / `.failure`) to route explicit interface directives.
*   **Entity (Data Model):** Comprises primitive model blueprints (`Crypto`) structured as flat structures conforming to decoding protocols for data interoperability.
*   **Router (Navigation & Dependency Injection):** Establishes explicit target architectures utilizing protocol compositions (`typealias EntryPoint = AnyView & UIViewController`). Manages unified object factories (`startExecution()`) to instantiate layers and cross-inject structural dependencies safely outside active view controllers.

## 🛠️ Tech Stack & Concepts Covered

*   Language: **Swift**
*   Interface Layout: **UIKit (Programmatic UI - No Storyboard)**
*   Architecture: **VIPER Pattern**
*   Design Concepts: **Protocol-Oriented Programming (POP)**, **Dependency Injection (DI)**
*   Networking & Multi-threading: **URLSession (Data Tasks)**, **GCD (Grand Central Dispatch / Main Async UI updates)**
*   Memory Safety: **Automatic Reference Counting (ARC)**, **Retain Cycle Elimination (`[weak self]`)**
