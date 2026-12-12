# nov/08/2026 06:47:28 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=loopback
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.230.1
/routing ospf instance
set [ find default=yes ] name=backbone router-id=10.20.251.1
/ip address
add address=172.168.10.115/24 interface=ether8 network=172.168.10.0
add address=10.20.230.1 interface=loopback network=10.20.230.1
add address=10.20.250.2/30 interface=ether1 network=10.20.250.0
add address=10.20.250.14/30 interface=ether5 network=10.20.250.12
add address=10.20.250.17/30 interface=ether3 network=10.20.250.16
add address=10.20.250.21/30 interface=ether2 network=10.20.250.20
add address=10.20.250.29/30 interface=ether4 network=10.20.250.28
/ip dhcp-client
add disabled=no interface=ether3
/routing bgp peer
add name=RR1 remote-address=10.20.251.2 remote-as=1111 update-source=loopback
/routing ospf interface
add interface=ether1 network-type=point-to-point
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether4 network-type=point-to-point
add interface=ether5 network-type=point-to-point
add interface=loopback passive=yes
/routing ospf network
add area=backbone network=10.20.250.0/30
add area=backbone network=10.20.230.1/32
add area=backbone network=10.20.250.16/30
add area=backbone network=10.20.250.20/30
add area=backbone network=10.20.250.28/30
add area=backbone network=10.20.250.12/30
/system identity
set name=AGG1
