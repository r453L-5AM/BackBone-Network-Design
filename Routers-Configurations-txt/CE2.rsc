# nov/08/2026 06:51:42 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=8888 router-id=3.3.3.3
/ip address
add address=172.168.10.121/24 interface=ether8 network=172.168.10.0
add address=10.20.253.2 interface=LOOPBACK network=10.20.253.2
add address=10.20.254.14/30 interface=ether1 network=10.20.254.12
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp peer
add name=PE2 remote-address=10.20.254.13 remote-as=1111 remote-port=0
/system identity
set name=CE2
