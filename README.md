# zEngine
<img width="1920" height="1200" alt="image" src="https://github.com/user-attachments/assets/92c817cd-cad0-46bf-b7ea-b4db56f1d3a5" />

A simple game engine in zig!

> zEngine is on its early time and lacks on so much features

## Why?

I want to learn zig and systems programming in some depth and chose to write a simple runtime which zEngine would originally be. I realised I could make it much bigger and now started working on the editor which is no where near complete.

## Features

- currently I can simply put that the engine as having a GLFW window with vsync off
- it has keyboard and mouse input
- event system
- a vtable which we can use to swap scene types
- delta-time movement for no vsync, so that speed doesnt depend on framerate (vsync is off by default)
- wrappers for shader and vertex buffers (ofc glsl)
- a small sandbox app for now, where we can move with WASD

## Requires?

you would need zig 0.17.1 to build and run this!

## Run

```
git clone https://github.com/lxsh-S/zEngine
cd zEngine
zig build run
```

## Use the engine

So, in zEngine a scene is a struct with four funcs:

- onStartup
- onUpdate
- onEvent
- onCleanup

## Reviewer?

Currently we only have a quad in the sandbox app with WASD controls. try it!, (the runtime, event manager and input system work behind the back) although the event manager logs to the terminal.The other features are still to be developed completely which I'll do after my final exams in march


- Get the released binary from the releases page
- make it executable

```
chmod +x ./zEngine
```

- run

```
./zEngine
```

## What I found hard to do?

I found making the scene vtable, splitting the engine from the game and the shader errors in the beginning of the project hard. Like I made the editor its own package and made it depend on the root and then I moved the the code for the quad from main.zig and into gamescene. So, now the engine calls the scene without knowing what's in it! :)

## AI declarations

Making this was out of my comfort zone and I have used opencode to fix some bugs and crashes that kept appearing
