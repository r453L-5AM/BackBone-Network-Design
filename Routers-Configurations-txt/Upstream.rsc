# nov/08/2026 06:43:58 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LoopBack
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=2222 redistribute-rip=yes
/ip address
add address=172.168.10.110/24 interface=ether8 network=172.168.10.0
add address=10.20.251.1 interface=LoopBack network=10.20.251.1
add address=10.20.252.1/30 interface=ether1 network=10.20.252.0
add address=10.20.252.5/30 interface=ether2 network=10.20.252.4
/ip dhcp-client
add disabled=no interface=ether2
/routing bgp peer
add name=RR1 remote-address=10.20.252.2 remote-as=1111
/system identity
set name=Upstream
