# nov/08/2026 06:51:15 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.230.6
/routing ospf instance
set [ find default=yes ] router-id=10.20.230.6
/ip address
add address=172.168.10.120/24 interface=ether8 network=172.168.10.0
add address=10.20.230.6 interface=LOOPBACK network=10.20.230.6
add address=10.20.250.46/30 interface=ether1 network=10.20.250.44
add address=10.20.250.58/30 interface=ether4 network=10.20.250.56
add address=10.20.254.5/30 interface=ether2 network=10.20.254.4
add address=10.20.254.13/30 interface=ether3 network=10.20.254.12
add address=10.20.250.50/30 interface=ether5 network=10.20.250.48
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp peer
add name=RR1 remote-address=10.20.251.2 remote-as=1111 update-source=LOOPBACK
add name=CE4 remote-address=10.20.254.6 remote-as=7777
add name=CE2 remote-address=10.20.254.14 remote-as=8888
/routing ospf interface
add interface=LOOPBACK passive=yes
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether4 network-type=point-to-point
add interface=ether5 network-type=point-to-point
add interface=ether1 network-type=point-to-point
/routing ospf network
add area=backbone network=10.20.230.6/32
add area=backbone network=10.20.250.44/30
add area=backbone network=10.20.250.48/30
add area=backbone network=10.20.250.56/30
add area=backbone network=10.20.254.4/30
add area=backbone network=10.20.254.12/30
/system identity
set name=PE2
