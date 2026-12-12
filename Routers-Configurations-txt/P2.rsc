# nov/08/2026 06:49:43 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.230.4
/routing ospf instance
set [ find default=yes ] router-id=10.20.230.4
/ip address
add address=172.168.10.118/24 interface=ether8 network=172.168.10.0
add address=10.20.230.4 interface=LOOPBACK network=10.20.230.4
add address=10.20.250.26/30 interface=ether1 network=10.20.250.24
add address=10.20.250.30/30 interface=ether4 network=10.20.250.28
add address=10.20.250.38/30 interface=ether3 network=10.20.250.36
add address=10.20.250.45/30 interface=ether2 network=10.20.250.44
add address=10.20.250.54/30 interface=ether5 network=10.20.250.52
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp network
add network=26.30.0.0/30 synchronize=no
/routing bgp peer
add name=RR1 remote-address=10.20.251.2 remote-as=1111 update-source=LOOPBACK
/routing ospf interface
add interface=LOOPBACK network-type=broadcast passive=yes
add interface=ether1 network-type=point-to-point
add interface=ether2 network-type=point-to-point
add interface=ether5 network-type=point-to-point
add interface=ether4 network-type=point-to-point
add interface=ether3 network-type=point-to-point
/routing ospf network
add area=backbone network=10.20.230.4/32
add area=backbone network=10.20.250.28/30
add area=backbone network=10.20.250.36/30
add area=backbone network=10.20.250.44/30
add area=backbone network=10.20.250.24/30
add area=backbone network=10.20.250.52/30
/system identity
set name=P2
