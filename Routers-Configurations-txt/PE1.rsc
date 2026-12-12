# nov/08/2026 06:50:47 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=LOOPBACK
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.230.5
/routing ospf instance
set [ find default=yes ] router-id=10.20.230.5
/ip address
add address=172.168.10.119/24 interface=ether8 network=172.168.10.0
add address=10.20.230.5 interface=LOOPBACK network=10.20.230.5
add address=10.20.250.42/30 interface=ether1 network=10.20.250.40
add address=10.20.250.57/30 interface=ether4 network=10.20.250.56
add address=10.20.254.1/30 interface=ether2 network=10.20.254.0
add address=10.20.254.9/30 interface=ether3 network=10.20.254.8
add address=10.20.250.53/30 interface=ether5 network=10.20.250.52
/ip dhcp-client
add disabled=no interface=ether1
/routing bgp network
add network=27.20.0.0/30 synchronize=no
/routing bgp peer
add name=RR1 remote-address=10.20.251.2 remote-as=1111 update-source=LOOPBACK
add name=CE1 remote-address=10.20.254.10 remote-as=5555
add name=CE3 remote-address=10.20.254.2 remote-as=6666
/routing ospf interface
add interface=ether1 network-type=point-to-point
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
add interface=ether4 network-type=point-to-point
add interface=ether5 network-type=point-to-point
/routing ospf network
add area=backbone network=10.20.230.5/32
add area=backbone network=10.20.250.40/30
add area=backbone network=10.20.250.56/30
add area=backbone network=10.20.254.0/30
add area=backbone network=10.20.254.8/30
add area=backbone network=10.20.250.52/30
/system identity
set name=PE1
