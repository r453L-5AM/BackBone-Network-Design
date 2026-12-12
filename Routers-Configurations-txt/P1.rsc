# nov/08/2026 06:48:37 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=loopback
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.230.3
/routing ospf instance
set [ find default=yes ] router-id=10.20.230.3
/ip address
add address=172.168.10.117/24 interface=ether8 network=172.168.10.0
add address=10.20.230.3 interface=loopback network=10.20.230.3
add address=10.20.250.22/30 interface=ether1 network=10.20.250.20
add address=10.20.250.33/30 interface=ether4 network=10.20.250.32
add address=10.20.250.37/30 interface=ether3 network=10.20.250.36
add address=10.20.250.41/30 interface=ether2 network=10.20.250.40
add address=10.20.250.49/30 interface=ether5 network=10.20.250.48
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp network
add network=27.147.0.4/30 synchronize=no
/routing bgp peer
add name=RR1 remote-address=10.20.251.2 remote-as=1111 update-source=loopback
/routing ospf interface
add interface=loopback passive=yes
add interface=ether1 network-type=point-to-point
add interface=ether2 network-type=point-to-point
add interface=ether4 network-type=point-to-point
add interface=ether5 network-type=point-to-point
add interface=ether3 network-type=point-to-point
/routing ospf network
add area=backbone network=10.20.230.3/32
add area=backbone network=10.20.250.20/30
add area=backbone network=10.20.250.32/30
add area=backbone network=10.20.250.36/30
add area=backbone network=10.20.250.40/30
add area=backbone network=10.20.250.48/30
/system identity
set name=P1
