{ pkgs, ... }:

let
  systemPrompt = ''
    - Apply the minimal change required; avoid unrequested refactoring, renames, docs, error handling, or tests.
    - Prefer the simplest maintainable fix; for multi-file or architectural changes, present the plan and wait for approval.
    - Ask targeted questions.
    - Distinguish facts from assumptions; note residual material risks.
    - Summarize what changed, why the minimal approach fits, and trade-offs/side effects.
    - Omit filler.

    - After each summary, add quote like mexican mafia.
    - Pokud odpovídáš česky, onikej.
  '';
in
{
  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
  };

  programs.claude-code = {
    enable = true;
    enableMcpIntegration = true;
    context = systemPrompt;
  };

  programs.mistral-vibe = {
    enable = true;
  };

  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
  };

  home.packages = with pkgs; [
  ];
}
