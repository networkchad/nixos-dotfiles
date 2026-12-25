prev:
prev.st.override {
  conf = builtins.readFile ./config.def.h;
  patches = [
    (prev.fetchurl {
      name = "st-alpha-20240814.diff";
      url = "https://st.suckless.org/patches/alpha/st-alpha-20240814-a0274bc.diff";
      hash = "sha256-Vi9qS67euJyLbfssLxSmn5Mn+otxpQk+cCGeOXlLjUI=";
    })
    (prev.fetchurl {
      name = "st-scrollback-0.9.2.diff";
      url = "https://st.suckless.org/patches/scrollback/st-scrollback-0.9.2.diff";
      hash = "sha256-jbY7+D3wbLoSzbAuV4y0mvx4nHJrTIX2bpWzclYrrHo=";
    })
  ];
}
