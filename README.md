
# Learning how to use SDL2 on Common Lisp

###### I am sorry I have fallen to the [dark side](https://github.com/emacs-evil/evil). It is too damn useful ;-;

This repo just has some progressively more complex code examples of using the cl-sdl2 wrapper/library.

It is mildly useful to have a breakdown of the library as to understand better what each section of the code is doing. I am using this for learning and future self reference (once it gets fat enough to do so).

> I might need to do some pull requests to the cl-sdl2, I think it is lacking some functionality for drawing polygons and could use some more examples.

---

I explored some resources in order to make this possible.

In special, take a look at:

 - [TatriX's code](https://github.com/TatriX/cl-sdl2-tutorial)

 - [Lisp games' basic example](https://github.com/lispgames/cl-sdl2/blob/main/examples/basic.lisp)

 - [The tutorial by Lazy Foo](https://lazyfoo.net/tutorials/SDL/)

 - [An explanation of the first code of TatriX's, by TatriX](https://sudonull.com/post/91526-Common-Lisp-SDL2-Tutorial)

> It is worth noting that TatriX's code is an implementation of Lazy Foo's tutorial

I broke down these resources into as much of a barebones example as possible and built from there.

---

> It is also worth saying why use and learn SDL2, I made this choice because I am interested in using the dynamic workflow of Lisp (specially with EMACS + SLIME which allows me to use SWANK so easily) to develop multimedia programs, maybe some math functions here, a physics simulator there and who knows, maybe I get good enough at this to make a game. No code was or will be written by AI in this repo because ... what would be the point?

> delay-swank-test.lisp is a test to figure out how the compile feature of SLIME works, I will keep the explaination as brief as possible: When re-compiling a piece of code it can't stop and re-run a already running process, but it can change whatever is currently not being run, or rather, it doesn't stop running process when they get re-compiled. So if your main loop is minimal and is really just calling other functions you can alter these functions and when they get called the new version will be called, but you won't be able to alter this loop while it is running. Play around with the 3 ways of looping format to see it in practice.
---
