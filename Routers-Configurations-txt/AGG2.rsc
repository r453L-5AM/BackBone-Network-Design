# nov/08/2026 06:48:07 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.230.2
/routing ospf instance
set [ find default=yes ] name=AGG1 router-id=10.20.230.2
/ip address
add address=172.168.10.116/24 interface=ether8 network=172.168.10.0
add address=10.20.230.2 interface=LOOPBACK network=10.20.230.2
add address=10.20.250.6/30 interface=ether1 network=10.20.250.4
add address=10.20.250.10/30 interface=ether5 network=10.20.250.8
add address=10.20.250.18/30 interface=ether3 network=10.20.250.16
add address=10.20.250.25/30 interface=ether2 network=10.20.250.24
add address=10.20.250.34/30 interface=ether4 network=10.20.250.32
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp network
add network=10.20.20.0/30 synchronize=no
/routing bgp peer
add name=RR1 remote-address=10.20.251.2 remote-as=1111 update-source=LOOPBACK
/routing ospf interface
add interface=ether1 network-type=point-to-point
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether4 network-type=point-to-point
add interface=ether5 network-type=point-to-point
/routing ospf network
add area=backbone network=10.20.230.2/32
add area=backbone network=10.20.250.16/30
add area=backbone network=10.20.250.4/30
add area=backbone network=10.20.250.8/30
add area=backbone network=10.20.250.24/30
add area=backbone network=10.20.250.32/30
/system identity
set name=AGG2
