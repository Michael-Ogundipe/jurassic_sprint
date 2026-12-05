# Prompt & Play: Building Games with AI and Flutter

Welcome! In this session, we’ll take a small game idea and work through the engineering decisions that turn it into a playable experience.

We’ll use **Gemini**, **Antigravity**, **Flutter**, and **Flame** to develop **Jurassic Sprint**, a simple 2D runner. You can follow along without a laptop or game-development experience. If you do have a computer set up for Flutter, you can try the steps yourself as we go.

## What you’ll learn

By the end, you should be able to:

- Describe a feature clearly before asking an AI coding agent to build it
- Turn a product requirement into a small technical plan
- Break a larger feature into focused prompts and implementation steps
- Review AI-generated changes instead of accepting them blindly
- Check behavior through both automated tests and real play

## Our workflow

We’ll follow this path from idea to playable game:

**Idea → PRD → architecture → task breakdown → implementation → playtest → tests and refinement**

At each step, pause to understand the decision before moving on. The prompts below are examples to adapt, not magic phrases.

### 1. Turn the idea into a PRD

Start by describing the game idea and asking questions. Agree on what the game should do before asking the agent to write code.

A useful PRD records:

- Who is playing and what they do
- The core game loop and controls
- What is included in the first version
- What is out of scope
- Acceptance criteria that can be checked by playing or testing

**Prompt to try**

> Help me shape this idea into a small offline-first 2D runner using Flutter and Flame: [describe your idea]. Ask clarifying questions first. Then write a concise PRD with the core loop, controls, scope, non-goals, and acceptance criteria. Do not write code yet.

### 2. Plan the architecture

Use the agreed PRD to decide which parts the game needs and what each part owns. For Jurassic Sprint, that includes the player, obstacles, obstacle spawner, game rules, game session, and interface.

**Prompt to try**

> Based on this approved PRD, propose a small Flutter and Flame architecture. List the components, each component’s responsibility, how game state flows, and any important risks. Do not implement it yet.

### 3. Break the work into manageable tasks

Ask for small steps with clear outcomes. Build a playable slice first, then add features such as obstacles, collisions, scoring, pause, and saved best score.

**Prompt to try**

> Break this architecture into small implementation tasks. For each task, include dependencies, acceptance criteria, and a practical way to verify it. Order the tasks so the game stays playable as we build.

### 4. Implement one task at a time

Give the agent the current task, relevant project files, and its acceptance criteria. Keep the change focused. After each task, inspect the diff and run the app before moving on.

**Prompt to try**

> Implement only the next agreed task: [task]. Follow the existing project structure and acceptance criteria. Keep the change focused. Afterward, summarize the files changed and how I can verify the behavior.

### 5. Play the game and report what you observe

Try the controls, collide with obstacles, pause, resume, and restart. Describe the behavior you actually saw. Clear observations help the agent diagnose problems.

**Prompt to try**

> I played the game and observed: [steps and result]. The expected behavior was: [expectation]. Inspect the relevant code, explain the likely cause, and suggest the smallest fix.

### 6. Verify and refine

Use automated tests for rules and state, and play the game to check the experience. Tests can confirm defined behavior; playing can reveal awkward timing or interactions that tests don’t cover.

**Prompt to try**

> Review this change against the acceptance criteria. Identify what is still missing and suggest focused tests. Don’t make unrelated changes.

## Jurassic Sprint

Jurassic Sprint is an offline-first, one-button runner. Keep the dinosaur moving, jump over cacti, and try to beat your best score.

- **Tap** or press **Space/Up** to start and jump
- Press **P/Escape** or use the pause button to pause and resume
- Choose **Run again** after game over
- The game saves your best score on this device

## Follow along on your computer

You don’t need a computer to participate. If you want to run the project yourself, install the Flutter SDK and use a browser target supported by Flutter.

Clone this repository and start the game:

```bash
git clone https://github.com/Michael-Ogundipe/jurassic_sprint.git
cd jurassic_sprint
flutter pub get
flutter run -d chrome
```

Check the code with:

```bash
flutter analyze
flutter test
```

## Find your way around the project

- `lib/main.dart` — app screen, keyboard focus, pause button, and status overlays
- `lib/jurassic_sprint_game.dart` — game lifecycle, input actions, scoring, and saved best score
- `lib/game_session.dart` — ready, running, paused, and game-over states
- `lib/game_rules.dart` — score-based obstacle speed and spawn timing
- `lib/components/player.dart` — player jump physics and collisions
- `lib/components/obstacle.dart` — obstacle movement and collisions
- `lib/components/obstacle_spawner.dart` — obstacle spawning
- `lib/components/jump_dust.dart` — visual feedback when the player jumps
- `test/` — tests for game rules and session state

## Keep exploring

Try applying the same workflow to another small game idea. Start with the player’s goal and the smallest playable loop, then plan, build, play, and improve one feature at a time.
