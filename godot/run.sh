#!/bin/zsh
cd ~/LUMITAS-Dev/godot-build
agy -p "Read ~/LUMITAS-Dev/godot-build/BRIEF.md in full and carry out every instruction in it exactly. Build the Godot project at ~/LUMITAS-Dev/godot-build/. When completely finished, make sure ~/LUMITAS-Dev/godot-build/BUILD-REPORT.md exists with the full report described in the brief." --dangerously-skip-permissions > ~/LUMITAS-Dev/godot-build/agy-build.log 2>&1
echo AGY_DONE rc=$? >> ~/LUMITAS-Dev/godot-build/agy-build.log
