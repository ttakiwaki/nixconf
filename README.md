<div align="center">
  <h1>taki's universal nix conf</h1>
  <p><em>My Nix Flake and Home Manager configuration for managing packages and dotfiles.</em></p>
</div>

<p align="center">
  Declarative dotfiles and package configurations managed by <strong>Nix</strong> and <strong>Home Manager</strong>.<br />
  Designed to be fully reproducible while keeping cross-platform terminal utilities isolated from OS-specific graphical configurations.
</p>

<br />

<table>
  <thead>
    <tr>
      <th width="50%">Currently Supported</th>
      <th width="50%">Planned Support</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        <ul>
          <li><strong>macOS</strong> (<code>aarch64-darwin</code>)</li>
        </ul>
      </td>
      <td>
        <ul>
          <li><strong>NixOS</strong> (<code>x86_64-linux</code>)</li>
          <li><strong>Arch Linux</strong> (<code>x86_64-linux</code>) sharing the exact same core environment as NixOS</li>
        </ul>
      </td>
    </tr>
  </tbody>
</table>

---

<div align="center">
  <h2>macOS</h2>
  <p>
    Built around a translucent, frosted-glass aesthetic.<br />
    Instead of static themes, the entire environment adapts dynamically to the current wallpaper.
  </p>
  <p>
    <img src="./previews/mac_preview.png" alt="macOS Preview" width="90%" />
  </p>
</div>

<table>
  <thead>
    <tr>
      <th width="22%">Component</th>
      <th>Details</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Dynamic Theming</strong></td>
      <td>
        Terminal and UI color palettes automatically synchronize to the currently set wallpaper using
        <a href="https://github.com/ttakiwaki/kwall"><strong>kwall</strong></a> (preinstalled via <a href="./flake.nix"><code>flake.nix</code></a>).
      </td>
    </tr>
    <tr>
      <td><strong>Custom Menu Bar</strong></td>
      <td>
        <a href="./dotfiles/mac_specific/sketchybar/sketchybarrc"><strong>SketchyBar</strong></a> replaces the native macOS bar, displaying time &amp; date, system buttons, and a custom media player widget.
        <br /><sub><em>Tip: Hide the native macOS menu bar in System Settings.</em></sub>
      </td>
    </tr>
    <tr>
      <td><strong>Window Borders</strong></td>
      <td>
        <a href="./dotfiles/mac_specific/borders/bordersrc"><strong>JankyBorders</strong></a> draws clean, colored outlines to define application focus, dynamically recolored via <a href="https://github.com/ttakiwaki/kwall"><strong>kwall</strong></a>.
      </td>
    </tr>
    <tr>
      <td><strong>Terminal &amp; Editor</strong></td>
      <td>
        GPU-accelerated <a href="./dotfiles/kitty/kitty.conf"><strong>Kitty</strong></a> terminal paired with a lightweight <a href="./dotfiles/nvim/init.lua"><strong>Neovim</strong></a> configuration built from scratch in <code>init.lua</code>, avoiding bloated frameworks.
      </td>
    </tr>
    <tr>
      <td><strong>Declarative Homebrew</strong></td>
      <td>
        macOS GUI apps and utilities (<code>kitty</code>, <code>vorssaint</code>, <code>media-control</code>, etc.) are managed strictly through a <a href="./hosts/macos/Brewfile"><code>Brewfile</code></a> hook that automatically installs missing apps and zaps unlisted ones.
      </td>
    </tr>
  </tbody>
</table>
