# nov/08/2026 06:45:19 by RouterOS 6.46
# software id = 
#
#
#
/interface bridge
add name=loopback
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/routing bgp instance
set default as=1111 router-id=10.20.251.2
/routing ospf instance
set [ find default=yes ] router-id=10.20.230.1
/ip address
add address=172.168.10.111/24 interface=ether8 network=172.168.10.0
add address=10.20.251.2 interface=loopback network=10.20.251.2
add address=10.20.252.2/30 interface=ether1 network=10.20.252.0
add address=10.20.250.1/30 interface=ether2 network=10.20.250.0
add address=10.20.250.9/30 interface=ether3 network=10.20.250.8
/ip dhcp-client
add disabled=no interface=ether2
/routing bgp network
add network=27.147.0.0/24 synchronize=no
/routing bgp peer
add name=AGG-1 out-filter=DWN remote-address=10.20.230.1 remote-as=1111 \
    route-reflect=yes update-source=loopback
add name=AGG2 out-filter=DWN remote-address=10.20.230.2 remote-as=1111 \
    route-reflect=yes update-source=loopback
add name=P1 out-filter=DWN remote-address=10.20.230.3 remote-as=1111 \
    route-reflect=yes update-source=loopback
add name=P2 out-filter=DWN remote-address=10.20.230.4 remote-as=1111 \
    route-reflect=yes update-source=loopback
add name=PE1 out-filter=DWN remote-address=10.20.230.5 remote-as=1111 \
    route-reflect=yes update-source=loopback
add name=PE2 out-filter=DWN remote-address=10.20.230.6 remote-as=1111 \
    route-reflect=yes update-source=loopback
add name=UPSTEAM out-filter=UP remote-address=10.20.252.1 remote-as=2222
/routing filter
add action=accept chain=UP prefix=27.147.0.0/24
add action=discard chain=UP
add action=discard chain=DWN prefix=27.147.0.0/24
add action=accept chain=DWN
/routing ospf interface
add interface=ether1 network-type=point-to-point
add interface=ether2 network-type=point-to-point
add interface=ether3 network-type=point-to-point
/routing ospf network
add area=backbone network=10.20.251.2/32
add area=backbone network=10.20.250.0/30
add area=backbone network=10.20.250.8/30
/system identity
set name=RR1
