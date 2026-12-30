# Camera

A webcam app for Linux laptops, written in [Blood](https://github.com/anomalyco/blood).

    ./setup.sh    # once, no sudo
    ./run.sh      # builds the first time, then opens
    ./install.sh  # adds Blood Camera to the apps menu (--remove takes it out)

After changing the code, run `./build.sh`. Tests: `BLOOD_CC=$PWD/tools/ui-clang ~/.blood/bin/blood test camera_tests.blood`

Photos go to `~/Pictures/Camera`, videos to `~/Videos/Camera`. Video needs `ffmpeg`.

| Key | Does |
|---|---|
| Space | take a photo, start or stop a video |
| V | switch between photo and video |
| M, G, N | mirror, grid lines, low light |
| = and - | zoom |
| Left and Right | turn the wheel |
| Esc | cancel the countdown |

`./camera-app --check` tests the camera and its speed without saving anything. `--demo` draws a test picture; add `video`, `count` or `broken` for the other states.

The lettering is [Barlow](https://github.com/jpt/barlow), under the licence in `assets/fonts/OFL.txt`. If the folder moves, run `./install.sh` again.
