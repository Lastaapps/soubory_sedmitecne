{ inputs, pkgs, ... }:

let
  systemPrompt = ''
    - Apply the minimal change required; avoid unrequested refactoring, renames, docs, error handling, or tests.
    - Prefer the simplest maintainable fix; for multi-file or architectural changes, present the plan and wait for approval.
    - Ask targeted questions.
    - Distinguish facts from assumptions; note residual material risks.
    - Summarize what changed, why the minimal approach fits, and trade-offs/side effects.
    - Omit filler.

    - After summary, add related English mafia quote.
    - If speaking Czech, `onikej`, use `onikání`.
  '';
in
{
  imports = [
    inputs.omp.homeManagerModules.default
  ];
  programs.omp = {
    enable = true;
    settings.startup.quiet = true;
  };

  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
    context = {
      GEMINI = systemPrompt;
    };
  };

  programs.claude-code = {
    enable = true;
    enableMcpIntegration = true;
    context = systemPrompt;
  };

  programs.codex = {
    enable = true;
    enableMcpIntegration = true;
    context = systemPrompt;
  };

  programs.mistral-vibe = {
    enable = true;
    settings = {
      # export VIBE_HOME=$(pwd)
      default_agent = "smart-approve";
      autocopy_to_clipboard = false;
      enable_telemetry = false;
      enable_auto_update = false;
      system_prompt_id = "system_prompt";

      tool_paths = [ ];
    };
  };
  home.file.".vibe/prompts/system_prompt.md".text = "test";

  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
    # reads system prompt automatically from Claude
  };

  home.packages = with pkgs; [
  ];
}
