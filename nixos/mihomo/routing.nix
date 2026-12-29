# Routing policy owned by this repository. Subscription updates cannot overwrite it.
{ providerName }:
{
  mode = "rule";

  proxies = [
    {
      name = "OFFICE-DIRECT";
      type = "direct";
      interface-name = "tap0";
    }
  ];

  proxy-groups = [
    {
      name = "节点选择";
      type = "select";
      proxies = [
        "自动选择"
        "DIRECT"
        "OFFICE-DIRECT"
      ];
      use = [ providerName ];
    }
    {
      name = "AI服务";
      type = "select";
      proxies = [
        "节点选择"
        "自动选择"
      ];
      use = [ providerName ];
    }
    {
      name = "影音娱乐";
      type = "select";
      proxies = [
        "节点选择"
        "自动选择"
        "DIRECT"
      ];
      use = [ providerName ];
    }
    {
      name = "海外游戏";
      type = "select";
      proxies = [
        "节点选择"
        "自动选择"
        "DIRECT"
      ];
      use = [ providerName ];
    }
    {
      name = "游戏下载";
      type = "select";
      proxies = [
        "DIRECT"
        "节点选择"
      ];
      use = [ providerName ];
    }
    {
      name = "自动选择";
      type = "url-test";
      use = [ providerName ];
      url = "http://cp.cloudflare.com/generate_204";
      interval = 300;
      tolerance = 50;
      timeout = 2000;
      max-failed-times = 3;
      lazy = true;
      hidden = true;
      exclude-filter = "\\[Home\\]";
      exclude-type = "Direct|Reject|RejectDrop";
      empty-fallback = "REJECT";
      expected-status = "204";
    }
  ];

  rule-providers = {
    "apple@cn" = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/apple@cn.mrs";
      path = "./ruleset/apple@cn.mrs";
      interval = 86400;
    };
    awavenue-ads = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/TG-Twilight/AWAvenue-Ads-Rule@main/Filters/AWAvenue-Ads-Rule-Clash.mrs";
      path = "./ruleset/awavenue-ads.mrs";
      interval = 86400;
    };
    category-ads-all = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/category-ads-all.mrs";
      path = "./ruleset/category-ads-all.mrs";
      interval = 86400;
    };
    category-entertainment = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/category-entertainment.mrs";
      path = "./ruleset/category-entertainment.mrs";
      interval = 86400;
    };
    category-game-platforms-download = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/category-game-platforms-download.mrs";
      path = "./ruleset/category-game-platforms-download.mrs";
      interval = 86400;
    };
    "category-games-!cn" = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/category-games-!cn.mrs";
      path = "./ruleset/category-games-!cn.mrs";
      interval = 86400;
    };
    cn = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/cn.mrs";
      path = "./ruleset/cn.mrs";
      interval = 86400;
    };
    cn-ip = {
      type = "http";
      behavior = "ipcidr";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geoip/cn.mrs";
      path = "./ruleset/cn-ip.mrs";
      interval = 86400;
    };
    direct-extra = {
      type = "inline";
      behavior = "domain";
      payload = [
        "+.push.apple.com"
        "apps.apple.com"
        "+.wmsjsteam.com"
        "+.st.dl.pinyuncloud.com"
        "+.shortconn.im.qcloud.com"
      ];
    };
    gfw = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/gfw.mrs";
      path = "./ruleset/gfw.mrs";
      interval = 86400;
    };
    google-cn = {
      type = "inline";
      behavior = "domain";
      payload = [
        "+.googleapis.cn"
        "+.google.cn"
        "+.g.cn"
        "+.ggpht.cn"
        "+.gstatic.cn"
        "+.googlecnapps.cn"
        "+.gkecnapps.cn"
        "+.gstaticcnapps.cn"
        "+.xn--ngstr-lra8j.com"
      ];
    };
    lan-ip = {
      type = "inline";
      behavior = "ipcidr";
      payload = [
        "127.0.0.0/8"
        "10.0.0.0/8"
        "172.16.0.0/12"
        "192.168.0.0/16"
        "100.64.0.0/10"
        "169.254.0.0/16"
        "::1/128"
        "fc00::/7"
        "fe80::/10"
      ];
    };
    "microsoft@cn" = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/microsoft@cn.mrs";
      path = "./ruleset/microsoft@cn.mrs";
      interval = 86400;
    };
    overseas-ai = {
      type = "http";
      behavior = "classical";
      format = "text";
      url = "https://raw.githubusercontent.com/viewer12/OverseasAI.list/main/rule/Clash/OverseasAI/OverseasAI.list";
      path = "./ruleset/overseas-ai.list";
      interval = 86400;
    };
    overseas-games = {
      type = "inline";
      behavior = "domain";
      payload = [
        "+.nikke-kr.com"
        "+.nikke-global.com"
        "+.nikke-en.com"
        "+.nikke-jp.com"
        "+.nikke-sea.com"
        "+.nikke-de.com"
        "+.nikke-fr.com"
        "+.jupiterlauncher.com"
        "+.intlgame.com"
        "+.levelinfinite.com"
        "+.playerinfinite.com"
        "+.fleetlogd.com"
        "+.igamecj.com"
        "+.pubgmobile.com"
        "+.honorofkings.com"
        "+.playdeltaforce.com"
        "+.asia.cschannel.anticheatexpert.com"
        "+.mobilelegends.com"
        "+.gryphline.com"
        "+.arknights.global"
        "+.arknights.jp"
        "+.bluearchiveyostar.com"
        "+.umamusume.jp"
        "+.fate-go.jp"
        "+.marvelrivals.com"
        "+.easebar.com"
        "+.valorant.com"
        "+.finalfantasyxiv.com"
        "+.square-enix-games.com"
        "+.pathofexile.com"
        "+.warframe.com"
        "+.eveonline.com"
        "+.amazongames.com"
        "+.playlostark.com"
        "+.battleye.com"
      ];
    };
    overseas-media = {
      type = "inline";
      behavior = "domain";
      payload = [
        "+.iq.com"
        "+.wetv.vip"
        "+.bilibili.tv"
        "+.tiktokrow-cdn.com"
        "+.tik-tokapi.com"
        "+.byteoversea.com"
        "+.ibytedtos.com"
        "+.paramountplus.com"
        "+.peacocktv.com"
        "atv-ps.amazon.com"
        "+.friday.tw"
        "+.fujitv.co.jp"
        "+.dmm.com"
      ];
    };
    p2p-apps = {
      type = "inline";
      behavior = "classical";
      payload = [
        "PROCESS-NAME,qbittorrent.exe"
        "PROCESS-NAME,qbittorrent"
        "PROCESS-NAME,qbittorrent-nox"
        "PROCESS-NAME,BitComet.exe"
        "PROCESS-NAME,uTorrent.exe"
        "PROCESS-NAME,BitTorrent.exe"
        "PROCESS-NAME,Transmission"
        "PROCESS-NAME,transmission-qt.exe"
        "PROCESS-NAME,transmission-daemon"
        "PROCESS-NAME,Thunder.exe"
        "PROCESS-NAME,tailscaled.exe"
        "PROCESS-NAME,tailscaled"
        "PROCESS-NAME,zerotier-one_x64.exe"
        "PROCESS-NAME,zerotier-one"
      ];
    };
    private = {
      type = "http";
      behavior = "domain";
      format = "mrs";
      url = "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@meta/geo/geosite/private.mrs";
      path = "./ruleset/private.mrs";
      interval = 86400;
    };
    tencent-trackers = {
      type = "inline";
      behavior = "domain";
      payload = [
        "+.trace.qq.com"
        "+.btrace.qq.com"
        "+.beacon.qq.com"
        "+.report.qq.com"
        "+.pingtas.qq.com"
        "+.pingtcss.qq.com"
        "+.stats.g.qq.com"
        "+.isdspeed.qq.com"
        "+.tp.linksgo.qq.com"
        "+.webpush.wx.qq.com"
        "+.gdt.qq.com"
        "+.e.qq.com"
        "+.l.qq.com"
        "+.pgdt.gtimg.cn"
        "+.adsmind.gdtimg.com"
      ];
    };
  };

  rules = [
    "DOMAIN-SUFFIX,wuh.xinpian.tech,OFFICE-DIRECT"
    "IP-CIDR,172.24.0.0/15,OFFICE-DIRECT,no-resolve"
    "DOMAIN,m1.tohno-2.top,DIRECT"
    "RULE-SET,private,DIRECT"
    "RULE-SET,lan-ip,DIRECT,no-resolve"
    "RULE-SET,awavenue-ads,REJECT"
    "RULE-SET,category-ads-all,REJECT"
    "RULE-SET,tencent-trackers,REJECT"
    "AND,((DOMAIN-REGEX,.),(RULE-SET,overseas-ai)),AI服务"
    "RULE-SET,overseas-games,海外游戏"
    "RULE-SET,overseas-media,影音娱乐"
    "RULE-SET,google-cn,节点选择"
    "RULE-SET,direct-extra,DIRECT"
    "AND,((RULE-SET,gfw),(RULE-SET,cn)),节点选择"
    "RULE-SET,apple@cn,DIRECT"
    "RULE-SET,microsoft@cn,DIRECT"
    "RULE-SET,cn,DIRECT"
    "RULE-SET,cn-ip,DIRECT,no-resolve"
    "RULE-SET,category-game-platforms-download,游戏下载"
    "RULE-SET,category-games-!cn,海外游戏"
    "RULE-SET,category-entertainment,影音娱乐"
    "RULE-SET,p2p-apps,DIRECT"
    "DST-PORT,123,DIRECT"
    "MATCH,节点选择"
  ];
}
