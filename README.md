# Domino AI — Adversarial Search and Decision-Making in Prolog

**Prolog | Artificial Intelligence | Minimax | Alpha-Beta Pruning | Heuristic Evaluation**

## Overview

This project implements an AI-based decision-making system for a two-player domino game using **Prolog**.

The program simulates domino gameplay and recommends strategic moves to one of the players using the **Minimax algorithm with Alpha-Beta Pruning** and a heuristic evaluation function.

The objective is to explore possible game states and select moves that maximize the player's chances of winning.

**Achievement: First Place in a Classroom Competition.**

## Key Features

- **AI Move Recommendations:** Suggests strategic moves based on the current game state.
- **Minimax Search:** Evaluates possible moves while considering the opponent's potential responses.
- **Alpha-Beta Pruning:** Reduces unnecessary exploration of the game tree.
- **Heuristic Evaluation:** Assigns values to game states to guide decision-making.
- **Game State Tracking:** Maintains information about playable board endpoints and player tiles.
- **Opponent Modeling:** Tracks tiles the opponent might possess and tiles they cannot possess based on available information.
- **Two-Player Simulation:** Supports interactive domino gameplay.

## AI and Decision-Making

### Minimax with Alpha-Beta Pruning

The program uses adversarial search to evaluate possible moves.

Minimax considers two opposing objectives:

- **Maximizing Player:** Selects moves intended to maximize the evaluation score.
- **Minimizing Player:** Represents the opponent, whose possible moves are considered when evaluating the current player's decisions.

Alpha-Beta Pruning improves search efficiency by eliminating branches that cannot influence the final decision.

### Heuristic Evaluation Function

The evaluation function assigns scores to game states based on the following criteria:

| Game State | Evaluation |
|---|---|
| Winning terminal state | 100 |
| Losing terminal state | 0 |
| Other evaluated states | Based on the number of tiles remaining in the opponent's hand |

For nonterminal states evaluated by the heuristic, a larger number of tiles in the opponent's hand is considered advantageous.

This approach allows the program to evaluate game situations beyond immediate wins and losses.

## Game State Representation

The program maintains information about:

- The values at both playable ends of the domino chain.
- The tiles currently held by the player.
- The tiles the opponent may possess.
- The tiles the opponent cannot possess.

This information is used to evaluate legal moves and estimate potential future game states.

### Domino Representation

The program uses a standard **double-six domino set**, containing tiles ranging from `(0,0)` to `(6,6)`.

Tiles must be entered in ascending order:

`(X,Y)` where `X =< Y`

For example, `(3,4)` is valid, but `(4,3)` is not treated as the same representation by the program.

## Technologies and Concepts

| Technology / Concept | Application |
|---|---|
| Prolog | Logic programming and game-state representation |
| Minimax | Adversarial decision-making |
| Alpha-Beta Pruning | Game-tree search optimization |
| Heuristic Evaluation | Strategic assessment of game states |
| Logical Inference | Reasoning about possible opponent tiles |
| Recursion and Backtracking | Exploration of alternative game states |

## Running the Program

The project requires a compatible Prolog environment and the relevant source files.

General execution steps:

1. Open a Prolog interpreter compatible with the program.
2. Load the main `.pl` source file. It is named Domino
3. Invoke the program's entry-point predicate.
4. Follow the instructions to enter the current game state and select moves.
5. Use the program's recommendations during gameplay.

The exact entry-point predicate and execution commands depend on the source file.

## Limitations

This project was developed as an academic implementation of adversarial search and heuristic decision-making.

Some limitations include:

- The program expects correctly formatted user input.
- Certain invalid gameplay actions are not automatically rejected.
- Domino tiles must be entered in their required canonical order.
- The quality of move recommendations depends on the search implementation, evaluation function, and available game-state information.

## Competition Result

**First Place — Classroom Domino AI Competition**

The program was used in a classroom competition and achieved first place.

The result demonstrates the practical application of adversarial search, heuristic evaluation, and logic programming to a competitive decision-making problem.

## Learning Outcomes

This project provided practical experience with:

- Implementing artificial intelligence algorithms in Prolog.
- Applying Minimax to a competitive two-player game.
- Using Alpha-Beta Pruning to optimize game-tree exploration.
- Designing heuristic evaluation functions.
- Representing game states using logical relationships.
- Reasoning under incomplete information about an opponent.
- Applying recursion and backtracking to search problems.

The project demonstrates how **logic programming and classical AI search techniques** can be combined to develop a strategic decision-making system.
