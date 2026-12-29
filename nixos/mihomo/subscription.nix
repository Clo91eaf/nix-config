# The subscription is a node source only. Its groups and rules are not loaded.
{
  providerName,
  urlPlaceholder,
}:
{
  proxy-providers = {
    ${providerName} = {
      type = "http";
      url = urlPlaceholder;
      interval = 86400;
      path = "./providers/subscription.yaml";
      proxy = "DIRECT";

      # Some providers choose the response format from the user agent.
      header.User-Agent = [ "clash-verge/v2.5.1" ];
    };
  };
}
