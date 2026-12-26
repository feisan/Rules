{% if request.target == "clash" or request.target == "clashr" %}

port: {{ default(global.clash.http_port, "7890") }}
socks-port: {{ default(global.clash.socks_port, "7891") }}
allow-lan: {{ default(global.clash.allow_lan, "true") }}
mode: Rule
log-level: {{ default(global.clash.log_level, "info") }}
external-controller: {{ default(global.clash.external_controller, "127.0.0.1:9090") }}

# 节点域名防污染映射（同步自 TAG/Yiyo/Forest 源，2026-12-26）
hosts:
  mk7294vx18.feishupkg.net: zk6381mv27.larkenterprise.net
  qp5831zn46.feishupkg.net: pn4729qx54.larkenterprise.net
  rw2168hf93.feishupkg.net: wf8153kr62.larkenterprise.net
  bt9472kc35.feishupkg.net: jt2946bz18.larkenterprise.net
  yv3816mp72.feishupkg.net: vc7532hn91.larkenterprise.net
  jn6259wd14.feishupkg.net: rm1864yp35.larkenterprise.net
  fz8143ql67.feishupkg.net: qx9271ld48.larkenterprise.net
  hc5728rx29.feishupkg.net: hb3548tw26.larkenterprise.net
  np3961vk85.feishupkg.net: ny6815fc73.larkenterprise.net
  xd7482bm31.feishupkg.net: kp4392vj16.larkenterprise.net
  kg2519tw64.feishupkg.net: fd8257mr49.larkenterprise.net
  vr8635pj42.feishupkg.net: xu3168zn57.larkenterprise.net
  ls4276qn58.feishupkg.net: lg5942pw83.larkenterprise.net
  kq4827mt19.ibytedapm.net: mq7382vk19.bytehwm.net
  rx1936nb82.ibytedapm.net: rx4169bn53.bytehwm.net
  vf7251lk46.ibytedapm.net: zt8251fw27.bytehwm.net
  pj3849wd27.ibytedapm.net: kp2947jd81.bytehwm.net
  ht9163qz51.ibytedapm.net: hv5638cm42.bytehwm.net
  bm5728xc93.ibytedapm.net: nw9174qx36.bytehwm.net
  nw2486fr15.ibytedapm.net: yb3826lt95.bytehwm.net
  zd8317kp64.ibytedapm.net: fc6519pr28.bytehwm.net
  xk5927mv41.feishucdn.net: qv6284mk37.ibytedapmo.com
  bp8361zr25.feishucdn.net: zn4159hp82.ibytedapmo.com
  nf2748wd63.feishucdn.net: wb7932fx16.ibytedapmo.com
  qj6193ht82.feishucdn.net: xm3748qn65.ibytedapmo.com
  vc4852lk17.feishucdn.net: xm3748qn65.ibytedapmo.com
  rm9274fx36.feishucdn.net: wb7932fx16.ibytedapmo.com
  tz3518pn94.feishucdn.net: zn4159hp82.ibytedapmo.com
  hw7639cg52.feishucdn.net: qv6284mk37.ibytedapmo.com
  bt5739kc82.feishucdn.net: zn4159hp82.ibytedapmo.com
  localhost: 127.0.0.1
  syria.sy: 127.0.0.1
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
    - https://223.6.6.6/dns-query
    - https://1.12.12.12/dns-query
  # 兑底：国内 DoT + 明文 UDP（纯 IP、国内网络必通）；8.8.8.8/1.1.1.1 在国内被墙，不可依赖
  fallback:
    - tls://223.5.5.5
    - tls://119.29.29.29
    - 223.5.5.5
    - 119.29.29.29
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
