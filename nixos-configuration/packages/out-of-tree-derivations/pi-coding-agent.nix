{
  pi-coding-agent,
  lib,

  curl,
  fd,
  jq,
  ripgrep,
  wget,

  cargo,
  ruff,

  forgejo-cli,
  gh,
  glab,
  tea,
}:

let
  env_PATH = lib.makeBinPath ([
    # general-purpose tools
    curl
    fd
    jq
    ripgrep
    wget

    # programming related tools
    cargo
    ruff

    # git forge
    forgejo-cli
    gh
    glab
    tea

    # self
    "$out"
  ]);

  upstreamPostFixup = ''
    wrapProgram $out/bin/pi --prefix PATH : ${
      lib.makeBinPath [
        ripgrep
        fd
      ]
    } \
      --set-default PI_SKIP_VERSION_CHECK 1
  '';
in

assert pi-coding-agent.postFixup == upstreamPostFixup;

(pi-coding-agent.overrideAttrs (oldAttrs: {
  postPatch = ''
        ${oldAttrs.postPatch or ""}

        substituteInPlace packages/coding-agent/src/modes/interactive/interactive-mode.ts \
          --replace-fail "// Main interactive loop" "await this.handleOpenExternalEditor();

                    // Main interactive loop"

        substituteInPlace packages/coding-agent/src/modes/interactive/interactive-mode.ts \
          --replace-fail "this.settingsManager.setLastChangelogVersion(VERSION);" ""

        substituteInPlace packages/coding-agent/src/core/system-prompt.ts \
          --replace-fail \
          "Pi documentation (read only when the user asks about the harness itself, its SDK, extensions, themes, skills, or TUI):
    - Main documentation: \''${getReadmePath()}
    - Additional docs: \''${getDocsPath()}
    - Examples: \''${getExamplesPath()} (extensions, custom tools, SDK)
    - When reading pi docs or examples, resolve docs/... under Additional docs and examples/... under Examples, not the current working directory
    - When asked about: extensions (docs/extensions.md, examples/extensions/), themes (docs/themes.md), skills (docs/skills.md), prompt templates (docs/prompt-templates.md), TUI components (docs/tui.md), keybindings (docs/keybindings.md), SDK integrations (docs/sdk.md), custom providers (docs/custom-provider.md), adding models (docs/models.md), packages (docs/packages.md), environment variables (docs/environment-variables.md), MCP servers (docs/mcp.md), codemode scripts and non-LLM models such as classifiers and image models (docs/codemode.md)
    - Before implementing harness changes, read the relevant docs and examples in full, following related cross-references." \
          ""
  '';

  postFixup = ''
    wrapProgram $out/bin/pi \
        --prefix PATH : ${env_PATH} \
        --set JITI_CACHE false \
        --set JITI_FS_CACHE false \
        --set JITI_MODULE_CACHE false \
        --set JITI_REBUILD_FS_CACHE false \
        --set JITI_REQUIRE_FS_CACHE false \
        --set NODE_DISABLE_COMPILE_CACHE 1 \
        --set NVIM_LOG_FILE /dev/null \
        --run 'export PI_CODING_AGENT_DIR="''${HOME}/.config/pi/agent"' \
        --run 'export TMPDIR="''${HOME}/.tmp/clanker-tmpdir"' \
        #EOF
  '';
}))
