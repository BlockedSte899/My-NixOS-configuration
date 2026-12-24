{ pkgs-unstable, osConfig, inputs, ... }:

let
  antigravity-auth = pkgs-unstable.fetchzip {
    url = "https://github.com/gulp79/opencode-antigravity-auth/releases/download/v2.1.2-gulp.10/opencode-antigravity-auth-2.1.2.tgz";
    hash = "sha256-eRpjk8SOo7HW6gmVZzQEjvNeJKMtTqjH7Bv5xbIrtWM=";
  };
in
{
  imports = [ inputs.opencode-llm-router.homeManagerModules.default ];
  home.packages = with pkgs-unstable; [ 
    opencode-desktop
    mcp-nixos 
    playwright-mcp 
    rust-analyzer 
    slint-lsp

    # required for rust + slint factory for gui check
    grim
    wtype
    ydotool
    jq
  ];
  programs.opencode.adaptiveRouter = {
    enable = true;
    defaults.maxLatencyMs = 600000;
    decision = "nvidia/perplexity-ai/pplx-decider-v1.3";
    models = {
      cheap = [
        {
          provider = "nvidia";
          #model = "stepfun-ai/step-5-preview";
          model = "thinkingmachines/inkling-2-mini";
          variant = "max";
          timeout = 300000;
        }
        "opencode/deepseek-v4.1-flash-free#high"
      ];
      balanced = [ "openai/gpt-6.1-terra#high" ];
      powerful = [ "openai/gpt-6.3-astra#medium" ];
    };
    routers.auto.strategy = "balanced";
  };
  programs.opencode = {
    enable = true;
    package = pkgs-unstable.opencode;
    settings = {
      agents.compaction.model = "opencode/hy4-flash-free";
      plugins = [
        #"github:vdistortion/opencode-openai-limits"
        "opencode-antigravity-auth@2.1.2"
        #"opencode-openai-limits"
        "@slkiser/opencode-quota"
        #{
        #  package = "@renjfk/opencode-model-fallback";
        #  options = {
        #    mappings = {
        #      "opencode/hy4-flash-free" = "nvidia/thinkingmachines/inkling-2-small";
        #      "opencode/big-pickle" = "nvidia/thinkingmachines/inkling-2-small";
        #    };
        #    cooldown_seconds = 600;
        #    notify_on_fallback = true;
        #  };
        #}
      ];
      provider = { 
        nvidia = {
          npm = "@ai-sdk/openai-compatible";
          name = "Nvidia NIM";
          options = {
            baseURL = "https://integrate.api.nvidia.com/v1";
            apiKey = "{file:${osConfig.age.secrets."nvidia-api-key".path}}";
            timeout = false;
            headerTimeout = 1500000;
            chunkTimeout = 120000;
          };
          models = {
            "z-ai/glm-5.3-flash" = {
              name = "GLM 5.3 Flash";
              limit.context = 1000000;
              limit.output = 944000;
            };
            "stepfun-ai/step-5-preview" = {
              name = "Step 5 Preview";
              limit.context = 1000000;
              limit.output = 64000;
            };
            "moonshotai/kimi-k3.1-pro" = {
              limit.context = 1000000;
              limit.output = 64000;
            };
            "thinkingmachines/inkling-2-small" = {
              limit.context = 1000000;
              limit.output = 500000;
            };
          };
        };
      };
      mcp = {
        nixos = {
          enabled = true;
          type = "local";
          command = [ "${pkgs-unstable.mcp-nixos}/bin/mcp-nixos" ];
        };
        context7 = {
          enabled = true;
          type = "remote";
          url = "https://mcp.context7.com/mcp";
        };
        exa = {
          enabled = true;
          type = "remote";
          url = "https://mcp.exa.ai/mcp";
          headers = {
            "x-api-key" = "{file:${osConfig.age.secrets."exa-api-key".path}}";
          };
        };
      };
      lsp = {
        slint = {
          command = [ "slint-lsp" ];
          extensions = [ ".slint" ];
        };
      };
    };
  };
}
