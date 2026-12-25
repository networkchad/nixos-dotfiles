prev:
prev.dwm.override {
  conf = builtins.readFile ./config.def.h;
  patches = [
    (prev.fetchurl {
      name = "dwm-uselessgap-20211119.diff";
      url = "https://dwm.suckless.org/patches/uselessgap/dwm-uselessgap-20211119-58414bee958f2.diff";
      hash = "sha256-gMt6da4fOP58oWfWNvuOkFBt3dYWXC8yy7DdGwLv9XY=";
    })
  ];
}
