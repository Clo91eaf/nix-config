{
  config,
  lib,
  pkgs,
  ...
}:
let
  providerName = "subscription";
  subscriptionUrlPlaceholder = "__MIHOMO_SUBSCRIPTION_URL__";
  controllerSecretPlaceholder = "__MIHOMO_CONTROLLER_SECRET__";

  settings =
    (import ./base.nix)
    // (import ./subscription.nix {
      inherit providerName;
      urlPlaceholder = subscriptionUrlPlaceholder;
    })
    // (import ./routing.nix { inherit providerName; })
    // {
      secret = controllerSecretPlaceholder;
    };

  configTemplate = (pkgs.formats.json { }).generate "mihomo-config-template.json" settings;

  startMihomo = pkgs.writeShellApplication {
    name = "start-mihomo";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.jq
      pkgs.mihomo
    ];
    text = ''
      subscription_url="$(cat "$CREDENTIALS_DIRECTORY/subscription")"
      controller_secret="$(cat "$CREDENTIALS_DIRECTORY/controller-secret")"

      jq \
        --arg subscription_url "$subscription_url" \
        --arg controller_secret "$controller_secret" \
        '.["proxy-providers"]["${providerName}"].url = $subscription_url
          | .secret = $controller_secret' \
        ${configTemplate} > "$STATE_DIRECTORY/config.json"

      chmod 0600 "$STATE_DIRECTORY/config.json"

      exec mihomo \
        -d "$STATE_DIRECTORY" \
        -f "$STATE_DIRECTORY/config.json" \
        -ext-ui ${pkgs.metacubexd}
    '';
  };
in
{
  age.secrets = {
    mihomo-subscription = {
      file = ../../secrets/mihomo-subscription.age;
      owner = "root";
      group = "root";
      mode = "0400";
    };
    mihomo-controller-secret = {
      file = ../../secrets/mihomo-controller-secret.age;
      owner = "root";
      group = "root";
      mode = "0400";
    };
  };

  services.mihomo = {
    enable = true;
    # The stock module requires configFile, but startMihomo replaces its
    # credential and ExecStart with the runtime renderer below.
    configFile = configTemplate;
    webui = pkgs.metacubexd;
    tunMode = true;
    processesInfo = true;
  };

  systemd.services.mihomo.serviceConfig = {
    ExecStart = lib.mkForce (lib.getExe startMihomo);
    LoadCredential = lib.mkForce [
      "subscription:${config.age.secrets.mihomo-subscription.path}"
      "controller-secret:${config.age.secrets.mihomo-controller-secret.path}"
    ];
    AmbientCapabilities = lib.mkForce [
      "CAP_NET_ADMIN"
      "CAP_NET_BIND_SERVICE"
      "CAP_DAC_READ_SEARCH"
      "CAP_SYS_PTRACE"
    ];
    CapabilityBoundingSet = lib.mkForce [
      "CAP_NET_ADMIN"
      "CAP_NET_BIND_SERVICE"
      "CAP_DAC_READ_SEARCH"
      "CAP_SYS_PTRACE"
    ];
    StateDirectoryMode = "0700";
  };
}
