# HyperOS NavTweaks v1.0.2

**Made by Raisul**

A Magisk module profile for HyperOS 3 gesture navigation.

## v1.0.2 profile
- Sets navigation bar height (`BH`) to `0dp`.
- Sets navigation frame height (`FH`) to `0dp`.
- Keeps the gesture-height resource at `32dp` to avoid intentionally zeroing the gesture touch resource.
- Deletes `global hide_gesture_line` repeatedly after boot.
- Uses a clean branded installer screen with no volume-key prompts.
- Module display name: **HyperOS NavTweaks**.

## Install
1. Disable/remove the previous HideNavBar module.
2. Flash this ZIP in Magisk.
3. Reboot.
4. Test swipe-up Home, Recents, back gestures, and Circle to Search.

## Important
The resource changes are an informed profile based on the supplied NavTweaks source, not a verified Xiaomi HyperOS 3.0.6 device test. HyperOS may reserve bottom insets independently of these overlay resources. Keeping a 32dp gesture-height resource may preserve a gesture input region, but Circle to Search compatibility is not guaranteed.

Boot log: `/data/local/tmp/hyperos_navtweaks.log`

## License
This is a modified package based on GPL-3.0-licensed source material. The original `LICENSE` file is retained. This build is modified and maintained by Raisul.
