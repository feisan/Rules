{% if request.target == "clash" or request.target == "clashr" %}

port: {{ default(global.clash.http_port, "7890") }}
socks-port: {{ default(global.clash.socks_port, "7891") }}
allow-lan: {{ default(global.clash.allow_lan, "true") }}
mode: Rule
log-level: {{ default(global.clash.log_level, "info") }}
external-controller: {{ default(global.clash.external_controller, "127.0.0.1:9090") }}
# LYF 专用 Clash 模板：DNS 常开（不再依赖 clash.dns=1 参数），国内 DoH 直连解析
dns:
  enable: true
  listen: :1053
  ipv6: false
  enhanced-mode: fake-ip
  fake-ip-range: 198.18.0.1/16
  # FakeDNS 排除清单：STUN/NAT、游戏联机、系统连通性检测、谷歌 FCM 推送、苹果 APNs 推送拿真实 IP
  fake-ip-filter:
    - '*.lan'
    - '*.local'
    - '*.localdomain'
    - '+.ts.net'
    - '+.tailscale.com'
    - '+.tailscale.io'
    - mtalk.google.com
    - mtalk4.google.com
    - mtalk5.google.com
    - mtalk6.google.com
    - alt1-mtalk.google.com
    - alt2-mtalk.google.com
    - alt3-mtalk.google.com
    - alt4-mtalk.google.com
    - alt5-mtalk.google.com
    - android.googleapis.com
    - fcmtoken.googleapis.com
    - device-provisioning.googleapis.com
    - +.push.apple.com
    - captive.apple.com
    - detectportal.firefox.com
    - hotspot-detect.mozilla.org
    - connectivitycheck.gstatic.com
    - clients3.google.com
    - network-test.debian.org
    - nmcheck.gnome.org
    - +.home.arpa
    - +.internal
    - time.windows.com
    - +.time.google.com
    - +.pool.ntp.org
    - +.nintendo.net
    - +.playstation.net
    - '+.msftconnecttest.com'
    - '+.msftncsi.com'
    - '+.xboxlive.com'
    - '*.srv.nintendo.net'
    - '*.stun.playstation.net'
    - 'stun.*'
    - '+.time.apple.com'
    - 'pool.ntp.org'
    - '+.ntp.org.cn'
  default-nameserver:
    - 223.5.5.5
    - 119.29.29.29
  nameserver:
    - https://223.5.5.5/dns-query
    - https://doh.pub/dns-query
    - https://1.12.12.12/dns-query
  # 国际兜底：国内 DoH 不可达时接管解析（海外/异网防 context deadline exceeded）；fallback-filter 防污染结果
  fallback:
    - tls://8.8.8.8
    - tls://1.1.1.1
    - https://dns.google/dns-query
  fallback-filter:
    geoip: true
    geoip-code: CN
    ipcidr:
      - 240.0.0.0/4
{% if local.clash.new_field_name == "true" %}
proxies: ~
proxy-groups: ~
rules: ~
{% else %}
Proxy: ~
Proxy Group: ~
Rule: ~
{% endif %}

{% endif %}
