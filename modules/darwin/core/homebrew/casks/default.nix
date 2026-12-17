_: {
  homebrew.taps = [
    {
      name = "apps2samsung/apps2samsung";
      trusted = true;
    }
  ];

  homebrew.casks =
    map
      (cask: {
        name = cask;
        greedy = true;
      })
      [
        "apps2samsung/apps2samsung/apps2samsung"
        "betterdisplay"
        "brave-browser"
        "chatgpt"
        "claude"
        "datagrip"
        "discord"
        "docker-desktop"
        "ghostty"
        "google-chrome"
        "herdr-app"
        "karabiner-elements"
        "keycastr"
        "libreoffice"
        "logi-options+"
        "nvidia-geforce-now"
        "obsidian"
        "ollama-app"
        "postman"
        "raycast"
        "raspberry-pi-imager"
        "shottr"
        "tailscale-app"
        "todoist-app"
        "tor-browser"
        "vial"
        "viber"
        "visual-studio-code"
      ];
}
