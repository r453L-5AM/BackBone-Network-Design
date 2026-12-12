# nov/08/2026 06:52:47 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=5555 router-id=5.5.5.5
/ip address
add address=172.168.10.124/24 interface=ether8 network=172.168.10.0
add address=10.20.253.1 interface=LOOPBACK network=10.20.253.1
add address=10.20.254.10/30 interface=ether1 network=10.20.254.8
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp peer
add name=PE1 remote-address=10.20.254.9 remote-as=1111
/system identity
set name=CE1
