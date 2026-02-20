Project where I'm looking at Godot game engine

Main goal is to see how to kickstart work in that engine:
- How to do entry point
- How to handle connections
- How to control data flow
- What patterns are being used
- What approaches are common

Mainly what I found out at the first glance - heavy use of `Signals `and especially `EventBus` as a thing to make loose coupling.

# Project flow
## Main Scene
Scene, where game initializes with. Can say thats is scene where the gameplay is being presented. Scene consist of `Main`->`WorldContainer`
WorldContainer - node, where each gameplay node is stored:
- Player
- Levels
- UI
- WorldEnvironmnent

## Player
Interesting thing about player that is visual representation is separated from logic skeleton. Main idea is to have ability to set any model user might need at any circumstances.

## Autoloads
Several autoloads being used in order to provide functionality.
- LevelManager. Loads and swaps active scene. Can be made more robust in order to handle streaming.
- PlayerManager. Handles how player should be placed in hierarchy.
- EventBus.

For this tech demo, where game starts and loads level and player is a little overengineered. I agree, but I wanted to explore this engine and how user should create gameplay code in a medium sized game (first person shooter, etc.)
