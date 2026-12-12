# nov/08/2026 06:52:27 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=7777 router-id=7.7.7.7
/ip address
add address=172.168.10.123/24 interface=ether8 network=172.168.10.0
add address=10.20.253.4 interface=LOOPBACK network=10.20.253.4
add address=10.20.254.6/30 interface=ether1 network=10.20.254.4
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp peer
add name=PE2 remote-address=10.20.254.5 remote-as=1111
/system identity
set name=CE4
