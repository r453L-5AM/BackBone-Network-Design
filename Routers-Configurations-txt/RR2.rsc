# nov/08/2026 06:46:40 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=loopback
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=172.168.10.112/24 interface=ether8 network=172.168.10.0
add address=10.20.251.3 interface=loopback network=10.20.251.3
add address=10.20.252.6/30 interface=ether1 network=10.20.252.4
add address=10.20.250.5/30 interface=ether2 network=10.20.250.4
add address=10.20.250.13/30 interface=ether3 network=10.20.250.12
/ip dhcp-client
add disabled=no interface=ether1
/routing ospf interface
add interface=loopback passive=yes
add interface=ether2
add interface=ether3
/routing ospf network
add area=backbone network=10.20.251.3/32
add area=backbone network=10.20.252.4/30
add area=backbone network=10.20.252.12/30
/system identity
set name=RR2
