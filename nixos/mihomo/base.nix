# Engine, listener, TUN, and DNS settings owned by this host.
{
  mixed-port = 7897;
  allow-lan = false;
  log-level = "info";
  ipv6 = false;
  external-controller = "127.0.0.1:9090";
  unified-delay = true;

  external-controller-cors = {
    allow-origins = [ "*" ];
    allow-private-network = true;
  };

  tun = {
    enable = true;
    stack = "gvisor";
    device = "Mihomo";
    mtu = 1500;
    auto-route = true;
    auto-detect-interface = true;
    dns-hijack = [ "any:53" ];
    strict-route = false;
  };

  dns = {
    enable = true;
    listen = ":53";
    ipv6 = false;
    enhanced-mode = "redir-host";
    default-nameserver = [
      "system"
      "223.6.6.6"
      "8.8.8.8"
    ];
    nameserver = [
      "https://doh.pub/dns-query"
      "https://dns.alidns.com/dns-query"
    ];
    nameserver-policy = {
      "+.wuh.xinpian.tech" = [ "172.24.7.1" ];
    };
    proxy-server-nameserver = [
      "https://doh.pub/dns-query"
      "https://dns.alidns.com/dns-query"
      "tls://223.5.5.5"
    ];
    prefer-h3 = false;
    respect-rules = false;
    use-system-hosts = false;
  };

  find-process-mode = "strict";

  profile.store-selected = true;

  sniffer = {
    enable = true;
    force-dns-mapping = true;
    override-destination = true;
    parse-pure-ip = true;
    skip-domain = [
      "Mijia Cloud"
      "+.apple.com"
    ];
    sniff = {
      HTTP.ports = [
        80
        "8080-8880"
      ];
      QUIC.ports = [
        443
        8443
      ];
      TLS.ports = [
        443
        8443
      ];
    };
  };

  tcp-concurrent = true;
  keep-alive-idle = 600;
  keep-alive-interval = 600;
}
