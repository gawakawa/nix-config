{ pkgs, ... }:
{
  # Clang 23 rejects incompatible pointer types in wezterm's vendored cairo.
  programs.wezterm.package = pkgs.wezterm.overrideAttrs (old: {
    env = old.env or { } // {
      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
    };
  });
}
