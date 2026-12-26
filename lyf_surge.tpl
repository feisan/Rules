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
encrypted-dns-server = https://223.5.5.5/dns-query, https://doh.pub/dns-query, https://1.12.12.12/dns-query, https://dns.google/dns-query, https://1.1.1.1/dns-query
# 劫持常见硬编码 DNS 的明文查询，统一交给 Surge 解析
hijack-dns = 8.8.8.8:53, 8.8.4.4:53, 1.1.1.1:53, 1.0.0.1:53
# FakeDNS 排除清单：STUN/NAT、游戏联机、系统连通性检测、谷歌 FCM 推送、苹果 APNs 推送必须拿真实 IP，避免微信语音/联机/推送/上网认证异常
always-real-ip = *.srv.nintendo.net, *.stun.playstation.net, xbox.*.microsoft.com, *.xboxlive.com, *.msftncsi.com, *.msftconnecttest.com, stun.*, +.time.apple.com, pool.ntp.org, +.ntp.org.cn, *.ts.net, *.tailscale.com, *.tailscale.io, mtalk.google.com, mtalk4.google.com, mtalk5.google.com, mtalk6.google.com, alt1-mtalk.google.com, alt2-mtalk.google.com, alt3-mtalk.google.com, alt4-mtalk.google.com, alt5-mtalk.google.com, android.googleapis.com, fcmtoken.googleapis.com, device-provisioning.googleapis.com, *.push.apple.com, captive.apple.com, detectportal.firefox.com, hotspot-detect.mozilla.org, connectivitycheck.gstatic.com, clients3.google.com, network-test.debian.org, nmcheck.gnome.org, +.home.arpa, +.internal, time.windows.com, +.time.google.com, +.pool.ntp.org, +.nintendo.net, +.playstation.net
exclude-simple-hostnames = true

test-timeout = 4
internet-test-url = http://connect.rom.miui.com/generate_204
proxy-test-url = http://www.gstatic.com/generate_204
geoip-maxmind-url = https://testingcf.jsdelivr.net/gh/alecthw/mmdb_china_ip_list@release/lite/Country.mmdb

[Replica]
hide-apple-request = true
hide-crashlytics-request = true
use-keyword-filter = false
hide-udp = false
hide-crash-reporter-request = true

{% endif %}
