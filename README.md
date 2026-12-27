# ANI — Intelligent Animation API

A 2D animation library written in C and rendered using OpenGL/GLUT. The engine organizes an animation into panels, layers, objects and geometric figures. Objects can have state machines, condition-based transitions, collision geometry and simple physics.

The included demonstration simulates a character walking toward an obstacle, detecting it and jumping.

## Build and run

Requires GCC or Clang, Make and FreeGLUT/OpenGL development libraries. On Debian or Ubuntu, install `freeglut3-dev`; on MSYS2 MinGW, install the corresponding FreeGLUT package.

```sh
make
./ani-demo
```

On MSYS2 MinGW, use `make GL_LIBS="-lfreeglut -lopengl32 -lglu32"`. Run the program from a desktop session with an OpenGL display.

Controls: Space toggles playback, Left/Right steps through frames while paused, and T toggles the debug view. Close the window to leave.

## API

- [ani.h](ani.h) defines the scene hierarchy, physics, status callbacks and shape types.
- [ani.c](ani.c) implements frame generation, collision and state transitions, and the OpenGL renderer.
- [main.c](main.c) builds and runs the walk/jump demonstration.
- [libs/](libs/) contains the underlying graph, hash and list structures.

This is an early educational animation engine. It demonstrates the design behind the later [YAHAIRA platform](https://github.com/Judacio500/YAHAIRA), rather than a general-purpose game engine with a stable API.
