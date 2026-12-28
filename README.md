# Blood Rain

A Windows x64 screen saver: crimson rain falls from a dark sky, breaking into spray and ripples. The saver is written in Blood and calls Win32 directly. Full-screen mode synthesizes a seamless rain loop in memory. There are no bundled assets.

## Build

Use the existing Blood devcontainer. The first build uses `xwin` to download and cache the Windows SDK **inside the container**. Run the second command with `XWIN_ACCEPT_LICENSE=1` only if you accept the Microsoft SDK license. Subsequent builds can omit that setting.

```sh
devcontainer up --workspace-folder .
devcontainer exec --workspace-folder . env XWIN_ACCEPT_LICENSE=1 sh ./build-windows.sh
```

The output is `src/BloodRain.scr`. On Windows, right-click it and choose **Install**, or run `BloodRain.scr /s` directly. The build uses the Microsoft Visual C++ x64 runtime.

Open **Settings** in Windows' Screen Saver Settings, or run `BloodRain.scr /c`, to choose rain density (Light, Steady, Heavy) and sound volume (Off, Quiet, Normal, Loud). **OK** saves the choices for your Windows account; **Restore Defaults** selects Steady and Normal. Settings take effect the next time the saver or preview starts. Control Panel preview is always silent.

For the Blood tests:

```sh
devcontainer exec --workspace-folder . sh -c 'cd src && blood check && blood test'
```
