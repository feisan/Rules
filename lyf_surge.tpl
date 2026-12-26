{% if request.target == "surge" %}

[General]
loglevel = notify
bypass-system = true
skip-proxy = 127.0.0.1, 192.168.0.0/16, 10.0.0.0/8, 172.16.0.0/12, 100.64.0.0/10, localhost, *.local
# LYF 专用 Surge 模板：DNS 设置已按 2026-12 体检修正
bypass-tun = 192.168.0.0/16,10.0.0.0/8,172.16.0.0/12
# 上游 UDP DNS（国内直连解析，作为 DoH 的兜底）
dns-server = 223.5.5.5, 119.29.29.29
# DoH：国内双线优先 + 国际兜底尾（海外/异网防解析超时）；不用 h3/QUIC（常被拦截），不用已停摆的 rubyfish/cfiec
encrypted-dns-server = https://223.5.5.5/dns-query, https://223.6.6.6/dns-query, https://1.12.12.12/dns-query, tls://223.5.5.5, tls://119.29.29.29
# 劫持常见硬编码 DNS 的明文查询，统一交给 Surge 解析
hijack-dns = 8.8.8.8:53, 8.8.4.4:53, 1.1.1.1:53, 1.0.0.1:53
# FakeDNS 排除清单：STUN/NAT、游戏联机、系统连通性检测、谷歌 FCM 推送、苹果 APNs 推送必须拿真实 IP，避免微信语音/联机/推送/上网认证异常
always-real-ip = *.srv.nintendo.net, *.stun.playstation.net, xbox.*.microsoft.com, *.xboxlive.com, *.msftncsi.com, *.msftconnecttest.com, stun.*, +.time.apple.com, pool.ntp.org, +.ntp.org.cn, *.ts.net, *.tailscale.com, *.tailscale.io, mtalk.google.com, mtalk4.google.com, mtalk5.google.com, mtalk6.google.com, alt1-mtalk.google.com, alt2-mtalk.google.com, alt3-mtalk.google.com, alt4-mtalk.google.com, alt5-mtalk.google.com, android.googleapis.com, fcmtoken.googleapis.com, device-provisioning.googleapis.com, *.push.apple.com, captive.apple.com, detectportal.firefox.com, hotspot-detect.mozilla.org, connectivitycheck.gstatic.com, clients3.google.com, network-test.debian.org, nmcheck.gnome.org, +.home.arpa, +.internal, time.windows.com, +.time.google.com, +.pool.ntp.org, +.nintendo.net, +.playstation.net
exclude-simple-hostnames = true

test-timeout = 4
internet-test-url = http://connect.rom.miui.com/generate_204
proxy-test-url = http://www.gstatic.com/generate_204
geoip-maxmind-url = https://testingcf.jsdelivr.net/gh/alecthw/mmdb_china_ip_list@release/lite/Country.mmdb

[Host]
# 节点域名防污染映射（同步自 TAG/Yiyo/Forest 源，2026-12-26）
mk7294vx18.feishupkg.net = zk6381mv27.larkenterprise.net
qp5831zn46.feishupkg.net = pn4729qx54.larkenterprise.net
rw2168hf93.feishupkg.net = wf8153kr62.larkenterprise.net
bt9472kc35.feishupkg.net = jt2946bz18.larkenterprise.net
yv3816mp72.feishupkg.net = vc7532hn91.larkenterprise.net
jn6259wd14.feishupkg.net = rm1864yp35.larkenterprise.net
fz8143ql67.feishupkg.net = qx9271ld48.larkenterprise.net
hc5728rx29.feishupkg.net = hb3548tw26.larkenterprise.net
np3961vk85.feishupkg.net = ny6815fc73.larkenterprise.net
xd7482bm31.feishupkg.net = kp4392vj16.larkenterprise.net
kg2519tw64.feishupkg.net = fd8257mr49.larkenterprise.net
vr8635pj42.feishupkg.net = xu3168zn57.larkenterprise.net
ls4276qn58.feishupkg.net = lg5942pw83.larkenterprise.net
kq4827mt19.ibytedapm.net = mq7382vk19.bytehwm.net
rx1936nb82.ibytedapm.net = rx4169bn53.bytehwm.net
vf7251lk46.ibytedapm.net = zt8251fw27.bytehwm.net
pj3849wd27.ibytedapm.net = kp2947jd81.bytehwm.net
ht9163qz51.ibytedapm.net = hv5638cm42.bytehwm.net
bm5728xc93.ibytedapm.net = nw9174qx36.bytehwm.net
nw2486fr15.ibytedapm.net = yb3826lt95.bytehwm.net
zd8317kp64.ibytedapm.net = fc6519pr28.bytehwm.net
xk5927mv41.feishucdn.net = qv6284mk37.ibytedapmo.com
bp8361zr25.feishucdn.net = zn4159hp82.ibytedapmo.com
nf2748wd63.feishucdn.net = wb7932fx16.ibytedapmo.com
qj6193ht82.feishucdn.net = xm3748qn65.ibytedapmo.com
vc4852lk17.feishucdn.net = xm3748qn65.ibytedapmo.com
rm9274fx36.feishucdn.net = wb7932fx16.ibytedapmo.com
tz3518pn94.feishucdn.net = zn4159hp82.ibytedapmo.com
hw7639cg52.feishucdn.net = qv6284mk37.ibytedapmo.com
bt5739kc82.feishucdn.net = zn4159hp82.ibytedapmo.com
localhost = 127.0.0.1
syria.sy = 127.0.0.1
apt-hcloud.dev = server:https://38.207.164.191:8080/dns-query
*.apt-hcloud.dev = server:https://38.207.164.191:8080/dns-query

[Replica]
hide-apple-request = true
hide-crashlytics-request = true
use-keyword-filter = false
hide-udp = false
hide-crash-reporter-request = true

{% endif %}
