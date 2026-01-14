Bus 001 Device 002: ID 1a40:0101 Terminus Technology Inc. Hub
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub

Linux version 4.9.109 (root@DraginoHK) (gcc version 7.3.0 (OpenWrt GCC 7.3.0 r7360-e15565a) ) #0 Fri Jun 29 16:58:53 2018
MyLoader: sysp=bb737be3, boardp=77b7589f, parts=b232fab3
bootconsole [early0] enabled
CPU0 revision is: 00019374 (MIPS 24Kc)
SoC: Atheros AR9330 rev 1
Determined physical RAM map:
 memory: 04000000 @ 00000000 (usable)
Initrd not found or empty - disabling initrd
Primary instruction cache 64kB, VIPT, 4-way, linesize 32 bytes.
Primary data cache 32kB, 4-way, VIPT, cache aliases, linesize 32 bytes
Zone ranges:
  Normal   [mem 0x0000000000000000-0x0000000003ffffff]
Movable zone start for each node
Early memory node ranges
  node   0: [mem 0x0000000000000000-0x0000000003ffffff]
Initmem setup node 0 [mem 0x0000000000000000-0x0000000003ffffff]
On node 0 totalpages: 16384
free_area_init_node: node 0, pgdat 80463ee4, node_mem_map 81000020
  Normal zone: 128 pages used for memmap
  Normal zone: 0 pages reserved
  Normal zone: 16384 pages, LIFO batch:3
pcpu-alloc: s0 r0 d32768 u32768 alloc=1*32768
pcpu-alloc: [0] 0 
Built 1 zonelists in Zone order, mobility grouping on.  Total pages: 16256
Kernel command line:  board=DRAGINO2 console=ttyATH0,115200 mtdparts=spi0.0:256k(u-boot)ro,16000k(firmware),64k(config),64k(art)ro rootfstype=squashfs noinitrd
PID hash table entries: 256 (order: -2, 1024 bytes)
Dentry cache hash table entries: 8192 (order: 3, 32768 bytes)
Inode-cache hash table entries: 4096 (order: 2, 16384 bytes)
Writing ErrCtl register=00000000
Readback ErrCtl register=00000000
Memory: 59900K/65536K available (3150K kernel code, 169K rwdata, 796K rodata, 292K init, 209K bss, 5636K reserved, 0K cma-reserved)
SLUB: HWalign=32, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
NR_IRQS:51
Clocks: CPU:400.000MHz, DDR:400.000MHz, AHB:200.000MHz, Ref:25.000MHz
clocksource: MIPS: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 9556302233 ns
sched_clock: 32 bits at 200MHz, resolution 5ns, wraps every 10737418237ns
Calibrating delay loop... 265.42 BogoMIPS (lpj=1327104)
pid_max: default: 32768 minimum: 301
Mount-cache hash table entries: 1024 (order: 0, 4096 bytes)
Mountpoint-cache hash table entries: 1024 (order: 0, 4096 bytes)
clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604462750000 ns
futex hash table entries: 256 (order: -1, 3072 bytes)
NET: Registered protocol family 16
MIPS: machine is Dragino Dragino v2
clocksource: Switched to clocksource MIPS
NET: Registered protocol family 2
TCP established hash table entries: 1024 (order: 0, 4096 bytes)
TCP bind hash table entries: 1024 (order: 0, 4096 bytes)
TCP: Hash tables configured (established 1024 bind 1024)
UDP hash table entries: 256 (order: 0, 4096 bytes)
UDP-Lite hash table entries: 256 (order: 0, 4096 bytes)
NET: Registered protocol family 1
PCI: CLS 0 bytes, default 32
Crashlog allocated RAM at address 0x3f00000
workingset: timestamp_bits=30 max_order=14 bucket_order=0
squashfs: version 4.0 (2009/01/31) Phillip Lougher
jffs2: version 2.2 (NAND) (SUMMARY) (LZMA) (RTIME) (CMODE_PRIORITY) (c) 2001-2006 Red Hat, Inc.
io scheduler noop registered
io scheduler deadline registered (default)
Serial: 8250/16550 driver, 1 ports, IRQ sharing disabled
ar933x-uart: ttyATH0 at MMIO 0x18020000 (irq = 11, base_baud = 1562500) is a AR933X UART
console [ttyATH0] enabled
bootconsole [early0] disabled
m25p80 spi0.0: found w25q128, expected m25p80
m25p80 spi0.0: w25q128 (16384 Kbytes)
4 cmdlinepart partitions found on MTD device spi0.0
Creating 4 MTD partitions on "spi0.0":
0x000000000000-0x000000040000 : "u-boot"
0x000000040000-0x000000fe0000 : "firmware"
2 uimage-fw partitions found on MTD device firmware
0x000000040000-0x0000001a0000 : "kernel"
0x0000001a0000-0x000000fe0000 : "rootfs"
mtd: device 3 (rootfs) set to be root filesystem
1 squashfs-split partitions found on MTD device rootfs
0x000000a40000-0x000000fe0000 : "rootfs_data"
0x000000fe0000-0x000000ff0000 : "config"
0x000000ff0000-0x000001000000 : "art"
libphy: Fixed MDIO Bus: probed
libphy: ag71xx_mdio: probed
ag71xx-mdio.1: Found an AR7240/AR9330 built-in switch
eth0: Atheros AG71xx at 0xba000000, irq 5, mode:GMII
ag71xx ag71xx.0: connected to PHY at ag71xx-mdio.1:04 [uid=004dd041, driver=Generic PHY]
eth1: Atheros AG71xx at 0xb9000000, irq 4, mode:MII
NET: Registered protocol family 10
NET: Registered protocol family 17
8021q: 802.1Q VLAN Support v1.8
VFS: Mounted root (squashfs filesystem) readonly on device 31:3.
Freeing unused kernel memory: 292K
This architecture does not have kernel memory protection.
random: fast init done
init: Console is alive
init: - watchdog -
kmodloader: loading kernel modules from /etc/modules-boot.d/*
usbcore: registered new interface driver usbfs
usbcore: registered new interface driver hub
usbcore: registered new device driver usb
ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
SCSI subsystem initialized
ehci-platform: EHCI generic platform driver
ehci-platform ehci-platform: EHCI Host Controller
ehci-platform ehci-platform: new USB bus registered, assigned bus number 1
ehci-platform ehci-platform: irq 3, io mem 0x1b000000
ehci-platform ehci-platform: USB 2.0 started, EHCI 1.00
hub 1-0:1.0: USB hub found
hub 1-0:1.0: 1 port detected
watchdog: Software Watchdog: cannot register miscdev on minor=130 (err=-16).
watchdog: Software Watchdog: a legacy watchdog module is probably present.
softdog: initialized. soft_noboot=0 soft_margin=60 sec soft_panic=0 (nowayout=0)
ohci_hcd: USB 1.1 'Open' Host Controller (OHCI) Driver
ohci-platform: OHCI generic platform driver
uhci_hcd: USB Universal Host Controller Interface driver
usbcore: registered new interface driver usb-storage
input: gpio-keys-polled as /devices/platform/gpio-keys-polled/input/input0
kmodloader: done loading kernel modules from /etc/modules-boot.d/*
init: - preinit -
usb 1-1: new high-speed USB device number 2 using ehci-platform
random: procd: uninitialized urandom read (4 bytes read)
hub 1-1:1.0: USB hub found
hub 1-1:1.0: 4 ports detected
IPv6: ADDRCONF(NETDEV_UP): eth0: link is not ready
mount_root: loading kmods from internal overlay
kmodloader: loading kernel modules from //etc/modules-boot.d/*
kmodloader: done loading kernel modules from //etc/modules-boot.d/*
jffs2: notice: (394) jffs2_build_xattr_subsystem: complete building xattr subsystem, 0 of xdatum (0 unchecked, 0 orphan) and 0 of xref (0 dead, 0 orphan) found.
block: attempting to load /tmp/jffs_cfg/upper/etc/config/fstab
block: extroot: not configured
jffs2: notice: (392) jffs2_build_xattr_subsystem: complete building xattr subsystem, 0 of xdatum (0 unchecked, 0 orphan) and 0 of xref (0 dead, 0 orphan) found.
block: attempting to load /tmp/jffs_cfg/upper/etc/config/fstab
block: extroot: not configured
mount_root: switching to jffs2 overlay
urandom-seed: Seeding with /etc/urandom.seed
procd: - early -
procd: - watchdog -
procd: - watchdog -
procd: - ubus -
random: ubusd: uninitialized urandom read (4 bytes read)
random: jshn: uninitialized urandom read (4 bytes read)
random: ubusd: uninitialized urandom read (4 bytes read)
procd: - init -
kmodloader: loading kernel modules from /etc/modules.d/*
ntfs: driver 2.1.32 [Flags: R/O MODULE].
loop: module loaded
ip6_tables: (C) 2000-2006 Netfilter Core Team
Netfilter messages via NETLINK v0.30.
ip_set: protocol 6
i2c /dev entries driver
u32 classifier
    input device check on
    Actions configured
Mirror/redirect action on
usbcore: registered new interface driver cdc_wdm
Loading modules backported from Linux version wt-2017-11-01-0-gfe248fc2c180
Backport generated by backports.git v4.14-rc2-1-31-g86cf0e5d
ip_tables: (C) 2000-2006 Netfilter Core Team
nf_conntrack version 0.5.0 (1024 buckets, 4096 max)
nf_conntrack_rtsp v0.7 loading
nf_nat_rtsp v0.7 loading
usbcore: registered new interface driver usbserial
usbcore: registered new interface driver usbserial_generic
usbserial: USB Serial support registered for generic
xt_time: kernel timezone is -0000
usbcore: registered new interface driver cdc_ether
usbcore: registered new interface driver cdc_ncm
usbcore: registered new interface driver cp210x
usbserial: USB Serial support registered for cp210x
usbcore: registered new interface driver ftdi_sio
usbserial: USB Serial support registered for FTDI USB Serial Device
usbcore: registered new interface driver huawei_cdc_ncm
PPP generic driver version 2.4.2
NET: Registered protocol family 24
usbcore: registered new interface driver rndis_host
usbcore: registered new interface driver option
usbserial: USB Serial support registered for GSM modem (1-port)
usbcore: registered new interface driver qcserial
usbserial: USB Serial support registered for Qualcomm USB modem
ath: EEPROM regdomain: 0x0
ath: EEPROM indicates default country code should be used
ath: doing EEPROM country->regdmn map search
ath: country maps to regdmn code: 0x3a
ath: Country alpha2 being used: US
ath: Regpair used: 0x3a
ieee80211 phy0: Selected rate control algorithm 'minstrel_ht'
ieee80211 phy0: Atheros AR9330 Rev:1 mem=0xb8100000, irq=2
kmodloader: done loading kernel modules from /etc/modules.d/*
input: gpio-keys-polled as /devices/platform/gpio-keys-polled/input/input1
Custom GPIO-based SPI driver version 0.1
br-lan: port 1(eth0) entered blocking state
br-lan: port 1(eth0) entered disabled state
device eth0 entered promiscuous mode
IPv6: ADDRCONF(NETDEV_UP): br-lan: link is not ready
IPv6: ADDRCONF(NETDEV_UP): eth1: link is not ready
eth1: link up (100Mbps/Full duplex)
IPv6: ADDRCONF(NETDEV_CHANGE): eth1: link becomes ready
ath: EEPROM regdomain: 0x8114
ath: EEPROM indicates we should expect a country code
ath: doing EEPROM country->regdmn map search
ath: country maps to regdmn code: 0x37
ath: Country alpha2 being used: DE
ath: Regpair used: 0x37
ath: regdomain 0x8114 dynamically updated by user
IPv6: ADDRCONF(NETDEV_UP): wlan0: link is not ready
br-lan: port 2(wlan0) entered blocking state
br-lan: port 2(wlan0) entered disabled state
device wlan0 entered promiscuous mode
IPv6: ADDRCONF(NETDEV_CHANGE): wlan0: link becomes ready
br-lan: port 2(wlan0) entered blocking state
br-lan: port 2(wlan0) entered forwarding state
IPv6: ADDRCONF(NETDEV_CHANGE): br-lan: link becomes ready
random: crng init done
random: 6 urandom warning(s) missed due to ratelimiting
device wlan0 left promiscuous mode
br-lan: port 2(wlan0) entered disabled state
IPv6: ADDRCONF(NETDEV_UP): wlan0: link is not ready
br-lan: port 2(wlan0) entered blocking state
br-lan: port 2(wlan0) entered disabled state
device wlan0 entered promiscuous mode
IPv6: ADDRCONF(NETDEV_CHANGE): wlan0: link becomes ready
br-lan: port 2(wlan0) entered blocking state
br-lan: port 2(wlan0) entered forwarding state


Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:05:09 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:05:09 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:05:19 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:05:19 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:05:35 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:05:35 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:05:39 UTC #####
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:05:39 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:05:39 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:05:50 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:05:50 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:06:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:06:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b01160026000291a35030c4208353d0fead98448d096a3462cd6d0e4dc3a62545a99e725c7a667fee8bfa3a125a48f21d2e149aefc75cd1125b85d89b85d8336fd049d6a0150bb1dcadfaf1e71079458553924aaf767bf8f85054db88f0b10cbdf6b456d3d8ff4df198de36f7e869fd
Wed Jan 14 11:06:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:06:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:06:03.204396Z","tmst":403585898,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":114,"data":"QNwbARYAJgACkaNQMMQgg1PQ/q2YRI0JajRizW0OTcOmJUWpnnJcemZ/7ov6OhJaSPIdLhSa78dc0RJbhdibhdgzb9BJ1qAVC7Hcrfrx5xB5RYVTkkqvdnv4+FBU24jwsQy99rRW09j/TfGY3jb36Gn9"}]}
Wed Jan 14 11:06:06 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:06:06 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:06:09 UTC #####
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (363 bytes)
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:06:09 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:06:09 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:06:21 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:06:21 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:06:36 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:06:36 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:06:39 UTC #####
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:06:39 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:06:39 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:06:52 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:06:52 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:07:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:07:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b011600270002b2fa554b4c74171f024764861c5ada80962899b881d7a3852ab63f91c592cf007763dde4bd9e1c2feaf9c2e29dfb1382898731c7b42ef099317479255d67181fa34b9c642c7fbf5e5d2cf100496dff699e4852afdcb78c9c6070c82b5281cd35d6d48fa2b33098d22c9d
Wed Jan 14 11:07:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:07:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:07:03.352213Z","tmst":463733714,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":115,"data":"QNwbARYAJwACsvpVS0x0Fx8CR2SGHFragJYombiB16OFKrY/kcWSzwB3Y93kvZ4cL+r5wuKd+xOCiYcxx7Qu8JkxdHklXWcYH6NLnGQsf79eXSzxAElt/2meSFKv3LeMnGBwyCtSgc011tSPorMwmNIsnQ=="}]}
Wed Jan 14 11:07:07 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:07:07 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:07:09 UTC #####
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (367 bytes)
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:07:09 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:07:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:07:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:07:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:07:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:07:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:07:09 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:07:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:07:23 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:07:23 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:07:38 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:07:38 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:07:39 UTC #####
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:07:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:07:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:07:54 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:07:54 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:08:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:08:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002800020f49fb88184da8bafcd450c766350cd590baea503bac0372e1a8e7b2afe84471e85f4f098adab4b933cab88e4e561a2208445124690a7da3c24ade4e8d09ac372e0a44cfe9cf5f9f4ff0bfbbe907fd190c9a8bc9d05f7d4bfdf47e197e9b982017878d87f6fb0f3fef96
Wed Jan 14 11:08:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:08:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:08:03.487833Z","tmst":523869338,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-27,"size":115,"data":"QNwbARYAKAACD0n7iBhNqLr81FDHZjUM1ZC66lA7rANy4ajnsq/oRHHoX08Jitq0uTPKuI5OVhoiCERRJGkKfaPCSt5OjQmsNy4KRM/pz1+fT/C/u+kH/RkMmovJ0F99S/30fhl+m5ggF4eNh/b7Dz/vlg=="}]}
Wed Jan 14 11:08:09 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:08:09 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:08:10 UTC #####
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (367 bytes)
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:08:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:08:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:08:24 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:08:24 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:08:40 UTC #####
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:08:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:08:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:08:40 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:08:40 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:08:55 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:08:55 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:09:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:09:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b011600290002f42fa793c740e044960dc3ebc282be3c059eb7cb3762323d5cd2d699d5ead2112c60beefecfb7acb476757d6b2106e9d75051246f826fd8cdca55083ca2f55ab6b4e11b4aba926a5a7a6a4f06425dc01950d2997c996f4c7f5de4804e72b3829b8f8980cafc4d98d4b7a
Wed Jan 14 11:09:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:09:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:09:03.628603Z","tmst":584010107,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":10.0,"rssi":-28,"size":115,"data":"QNwbARYAKQAC9C+nk8dA4ESWDcPrwoK+PAWet8s3YjI9XNLWmdXq0hEsYL7v7Pt6y0dnV9ayEG6ddQUSRvgm/YzcpVCDyi9Vq2tOEbSrqSalp6ak8GQl3AGVDSmXyZb0x/XeSATnKzgpuPiYDK/E2Y1Leg=="}]}
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:09:10 UTC #####
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (368 bytes)
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:09:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:09:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:09:11 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:09:11 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:09:26 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:09:26 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:09:40 UTC #####
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:09:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:09:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:09:42 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:09:42 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:09:57 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:09:57 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:10:00 2026 cron.info crond[1390]: USER root pid 7557 cmd /etc/init.d/DR_enable_rssh.sh start
Wed Jan 14 11:10:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:10:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002a0002818b33bbdd5e36a96292a8dfc0c554ea5be86d9737b5085b6966a5aefb77433dafc1e97b0f325fa3f062088b743c3778aa7886e9c0406698cab463922146b629e203308382c7bff55df698f32d2fb1a7cdb92b406371eeb07f0387dd029b2562ab0383c4c16b570608
Wed Jan 14 11:10:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:10:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:10:03.787467Z","tmst":644168968,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-29,"size":114,"data":"QNwbARYAKgACgYszu91eNqlikqjfwMVU6lvobZc3tQhbaWalrvt3Qz2vwel7DzJfo/BiCIt0PDd4qniG6cBAZpjKtGOSIUa2KeIDMIOCx7/1XfaY8y0vsafNuStAY3HusH8Dh90CmyViqwODxMFrVwYI"}]}
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:10:10 UTC #####
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (363 bytes)
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:10:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:10:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:10:12 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:10:12 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:10:28 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:10:28 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:10:40 UTC #####
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:10:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:10:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:10:43 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:10:43 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:10:59 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:10:59 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:11:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:11:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002b0002b6f2b836638c4d1110ee525a104cd369237087a4e934e69b961b5179b2ceba675ec17c53f8fd087d6646f375fec91cc2b39408f93e4fa2a0e412810e087aa19242305e2db51583dca6b64d781e9791d8eca13cd38bb8b152132a6e6fd8cb7ec46eff5c82401d56feb0
Wed Jan 14 11:11:03 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:11:03 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:11:03.906930Z","tmst":704288432,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":114,"data":"QNwbARYAKwACtvK4NmOMTREQ7lJaEEzTaSNwh6TpNOablhtRebLOumdewXxT+P0IfWZG83X+yRzCs5QI+T5PoqDkEoEOCHqhkkIwXi21FYPcprZNeB6XkdjsoTzTi7ixUhMqbm/Yy37Ebv9cgkAdVv6w"}]}
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:11:10 UTC #####
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (363 bytes)
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:11:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:11:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:11:14 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:11:14 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:11:30 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:11:30 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:11:40 UTC #####
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:11:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:11:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:11:45 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:11:45 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:12:00 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:12:00 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:12:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:12:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002c00026c76c887b0971a8b102c609b2fc6d673ae1b2ba3552a87858d8696f15344dae74781bc6131b9fdfd1678f0e7d23831b85302af8ed7bcbc9b0757acfe2a1b45f383589d5b69cad21c12bdd58ade9e8f66f72ded2932b92020425988efe8e42dc671b494af0f202f
Wed Jan 14 11:12:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:12:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:12:04.038720Z","tmst":764420224,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":112,"data":"QNwbARYALAACbHbIh7CXGosQLGCbL8bWc64bK6NVKoeFjYaW8VNE2udHgbxhMbn9/RZ48OfSODG4UwKvjte8vJsHV6z+KhtF84NYnVtpytIcEr3Vit6ej2b3Le0pMrkgIEJZiO/o5C3GcbSUrw8gLw=="}]}
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:12:10 UTC #####
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (363 bytes)
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:12:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:12:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:12:16 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:12:16 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:12:31 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:12:31 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:12:40 UTC #####
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:12:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:12:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:12:47 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:12:47 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:13:02 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:13:02 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:13:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:13:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002d000200aaa4b4e96064fb5f1b916d2f960a915bc925ede4eeeb425d4c70470b1478c4a0e2732e319a33ea8fe0bf3370e66f9e2b4935c7d364b4c1b657019db77b3c975c6f6d25f2cc71accdf7d290216b2d964b226d0d104d995bd009b037766c8ea00e6bd7ad2c61ae
Wed Jan 14 11:13:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:13:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:13:04.190985Z","tmst":824572486,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":10.0,"rssi":-28,"size":112,"data":"QNwbARYALQACAKqktOlgZPtfG5FtL5YKkVvJJe3k7utCXUxwRwsUeMSg4nMuMZoz6o/gvzNw5m+eK0k1x9NktMG2VwGdt3s8l1xvbSXyzHGszffSkCFrLZZLIm0NEE2ZW9AJsDd2bI6gDmvXrSxhrg=="}]}
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:13:10 UTC #####
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (364 bytes)
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:13:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:13:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:13:18 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:13:18 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:13:34 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:13:34 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:13:34 2026 user.notice iot_keep_alive: Reload IoT Service
Wed Jan 14 11:13:34 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ catch the SIGUSR1, starting reconnet the server ...
Wed Jan 14 11:13:34 2026 daemon.info lg01_pkt_fwd[1548]: lg01_pkt_fwd.c:333:init_socket(): INFO~ sockfd=5
Wed Jan 14 11:13:34 2026 daemon.info lg01_pkt_fwd[1548]: lg01_pkt_fwd.c:333:init_socket(): INFO~ sockfd=6
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:13:40 UTC #####
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:13:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:13:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 4 ms
Wed Jan 14 11:13:50 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:13:50 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:14:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:14:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002e000239c6da6d44d028c35ce58faec7710593d872ca3898c85e4f38cebde6179b1d88e6df69c1f4f1550efa4631717a6478d449a4b761dc02e4d83a900c3c09888b601b9d7dee6f61f8cbeef5762ff485a2edc8c69cf48838a4ff23c6db742b53c91f1e16358ffaef0d0014d8
Wed Jan 14 11:14:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:14:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:14:04.340189Z","tmst":884721691,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":115,"data":"QNwbARYALgACOcbabUTQKMNc5Y+ux3EFk9hyyjiYyF5POM695hebHYjm32nB9PFVDvpGMXF6ZHjUSaS3YdwC5Ng6kAw8CYiLYBudfe5vYfjL7vV2L/SFou3Ixpz0iDik/yPG23QrU8kfHhY1j/rvDQAU2A=="}]}
Wed Jan 14 11:14:05 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:14:05 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:14:10 UTC #####
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (367 bytes)
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:14:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:14:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:14:21 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:14:21 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:14:36 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:14:37 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:14:40 UTC #####
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 5 (100.00% acknowledged)
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:14:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:14:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:14:52 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:14:52 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:15:00 2026 cron.info crond[1390]: USER root pid 19864 cmd /etc/init.d/DR_enable_rssh.sh start
Wed Jan 14 11:15:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:15:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116002f0002575cbbd49c374158956e7dd9799ba0b0e5fbe54894fb64e39be9266c597d96e6e9a2336074801ce9c0220756f62857ec63e1006be0d8f00899336e98ffc284a519face72c299dbe4ab17ce93251b51effb539bfffddced8efb0dddc9d28bd2a470e2259c5c8a8af2b8
Wed Jan 14 11:15:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:15:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:15:04.451682Z","tmst":944833223,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":114,"data":"QNwbARYALwACV1y71Jw3QViVbn3ZeZugsOX75UiU+2Tjm+kmbFl9lubpojNgdIAc6cAiB1b2KFfsY+EAa+DY8AiZM26Y/8KEpRn6znLCmdvkqxfOkyUbUe/7U5v//dztjvsN3cnSi9KkcOIlnFyKivK4"}]}
Wed Jan 14 11:15:08 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:15:08 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:15:10 UTC #####
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (363 bytes)
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:15:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:15:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:15:23 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:15:23 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:15:39 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:15:39 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:15:40 UTC #####
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:15:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:15:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:15:54 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:15:54 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:16:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:16:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116003000022ee3eb3c8721429a16e6994d2ae59710568ecf03ae47a4e6a11eae843bbcc0a76793b6ef6decb08c8a29e526f8a03ab10820e042b821650590faefbee43666603115fcf4e6a0936c854493aaf91302c0772eb36c06b677c3cfaf247afcc9a312e426c30e65f53c5e4a
Wed Jan 14 11:16:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:16:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:16:04.592137Z","tmst":1004973639,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":10.0,"rssi":-28,"size":114,"data":"QNwbARYAMAACLuPrPIchQpoW5plNKuWXEFaOzwOuR6TmoR6uhDu8wKdnk7bvbeywjIop5Sb4oDqxCCDgQrghZQWQ+u++5DZmYDEV/PTmoJNshUSTqvkTAsB3LrNsBrZ3w8+vJHr8yaMS5CbDDmX1PF5K"}]}
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:16:10 UTC #####
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (365 bytes)
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:16:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:16:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:16:10 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:16:10 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:16:26 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:16:26 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:16:40 UTC #####
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:16:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:16:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:16:41 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:16:41 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:16:57 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:16:57 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:17:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:17:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116003100029da8a422f1fe1b9177b5beae52c8ff62ca169b7b135ae6951344115e311d99a92f31b82a1681f10b239319b3294ea4394b5ee0e6717abcdbee2af42ea504e07d9ba13f37d50f8b4eab87a2cde321d8bf4c405a11dfbad5fa7c099023d574d8157ac0881b86f8947d57
Wed Jan 14 11:17:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:17:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:17:04.730660Z","tmst":1065112161,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-29,"size":114,"data":"QNwbARYAMQACnaikIvH+G5F3tb6uUsj/YsoWm3sTWuaVE0QRXjEdmakvMbgqFoHxCyOTGbMpTqQ5S17g5nF6vNvuKvQupQTgfZuhPzfVD4tOq4eizeMh2L9MQFoR37rV+nwJkCPVdNgVesCIG4b4lH1X"}]}
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:17:10 UTC #####
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (364 bytes)
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:17:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:17:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:17:12 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:17:12 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:17:28 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:17:28 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:17:40 UTC #####
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:17:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:17:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:17:44 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:17:44 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:17:59 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:17:59 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:18:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:18:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b0116003200029289ca25344f2e651543f3a1cf80d743f0d81de20b2e783bf7557afbe0e70b3328e6ec430208734284ad887c11aec092ad13d5735278b22c654db94383ab1db47af2f3f528f2435ed38d45b401c99eb51a4b21e5a0af6b0adde2094f4e936ec222b5ff8147656ef9e5c2
Wed Jan 14 11:18:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:18:04 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:18:04.873234Z","tmst":1125254735,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-28,"size":115,"data":"QNwbARYAMgACkonKJTRPLmUVQ/Ohz4DXQ/DYHeILLng791V6++DnCzMo5uxDAghzQoStiHwRrsCSrRPVc1J4sixlTblDg6sdtHry8/Uo8kNe041FtAHJnrUaSyHloK9rCt3iCU9Ok27CIrX/gUdlbvnlwg=="}]}
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:18:10 UTC #####
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (368 bytes)
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:18:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:18:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:18:15 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:18:15 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:18:30 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:18:30 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:18:40 UTC #####
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 0 (0 bytes)
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:18:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:18:40 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms
Wed Jan 14 11:18:46 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:18:46 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:19:01 2026 user.notice iot_keep_alive: Internet Access OK: via eth1
Wed Jan 14 11:19:01 2026 user.notice iot_keep_alive: use WAN or WiFi for internet access now
Wed Jan 14 11:19:04 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:19:05 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ Receive(HEX):40dc1b01160033000284dfb0d96c954d1ecdf28bb491e77e2e3154b4b413be5c80f31cc103fcd0794e5ab0051efe3aa0cd7412180fda1ed410566dc4cfaf8ed1b1700fcade5e148462c47ec0ce8a77a5c0f2658033f4dff45845ce569c0e30c8934d199cc765bdd052cbe2440d938f253328f3
Wed Jan 14 11:19:05 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:19:05 2026 daemon.info lg01_pkt_fwd[1548]: RXTX~ (RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:19:05.021641Z","tmst":1185403142,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-29,"size":115,"data":"QNwbARYAMwAChN+w2WyVTR7N8ou0ked+LjFUtLQTvlyA8xzBA/zQeU5asAUe/jqgzXQSGA/aHtQQVm3Ez6+O0bFwD8reXhSEYsR+wM6Kd6XA8mWAM/Tf9FhFzlacDjDIk00ZnMdlvdBSy+JEDZOPJTMo8w=="}]}
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### 2026-01-14 11:19:10 UTC #####
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [UPSTREAM] ###
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets received by concentrator: 0
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets forwarded: 0 (0 bytes)
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA datagrams sent: 1 (368 bytes)
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PUSH_DATA acknowledged: 0.00%
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ### [DOWNSTREAM] ###
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_DATA sent: 6 (100.00% acknowledged)
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # PULL_RESP(onse) datagrams received: 0 (0 bytes)
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # RF packets sent to concentrator: 0 (0 bytes)
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ # TX errors: 0
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: REPORT~ ##### END #####
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]:
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ (json): [stat update] {"stat":{"time":"2026-01-14 11:19:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}
Wed Jan 14 11:19:10 2026 daemon.info lg01_pkt_fwd[1548]: INFO~ [up] PUSH_ACK received in 0 ms

LoRaLoRaWANHTTPMQTT TCP CustomNetwork System LogReadHomeLogout
LogRead
FreqINFO:
RF_RADIO struct: spiport=4, freq=868100000, sf=7
Lora Gateway service Mode=lorawan, gatewayID=a840411ed6904150, server=192.168.0.102
Logread Error:
Logread RxTxJson:
Receive(HEX):40dc1b01160033000284dfb0d96c954d1ecdf28bb491e77e2e3154b4b413be5c80f31cc103fcd0794e5ab0051efe3aa0cd7412180fda1ed410566dc4cfaf8ed1b1700fcade5e148462c47ec0ce8a77a5c0f2658033f4dff45845ce569c0e30c8934d199cc765bdd052cbe2440d938f253328f3

(RXPKT): [up] {"rxpk":[{"time":"2026-01-14T11:19:05.021641Z","tmst":1185403142,"chan":0,"rfch":1,"freq":868.100000,"stat":1,"modu":"LORA","datr":"SF7BW125","codr":"4/5","lsnr":9.0,"rssi":-29,"size":115,"data":"QNwbARYAMwAChN+w2WyVTR7N8ou0ked+LjFUtLQTvlyA8xzBA/zQeU5asAUe/jqgzXQSGA/aHtQQVm3Ez6+O0bFwD8reXhSEYsR+wM6Kd6XA8mWAM/Tf9FhFzlacDjDIk00ZnMdlvdBSy+JEDZOPJTMo8w=="}]}

Logread REPORT:
##### END #####

##### 2026-01-14 11:06:09 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (363 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:06:39 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:07:09 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (367 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:07:39 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:08:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (367 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:08:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:09:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (368 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:09:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:10:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (363 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:10:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:11:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (363 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:11:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:12:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (363 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:12:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:13:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (364 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:13:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:14:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (367 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:14:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 5 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:15:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (363 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:15:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:16:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (365 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:16:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:17:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (364 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:17:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:18:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (368 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:18:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:19:10 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 1 (368 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

##### 2026-01-14 11:19:40 UTC #####

### [UPSTREAM] ###

# RF packets received by concentrator: 0

# CRC_OK: 0.00%, CRC_FAIL: 0.00%, NO_CRC: 0.00%

# RF packets forwarded: 0 (0 bytes)

# PUSH_DATA datagrams sent: 0 (0 bytes)

# PUSH_DATA acknowledged: 0.00%

### [DOWNSTREAM] ###

# PULL_DATA sent: 6 (100.00% acknowledged)

# PULL_RESP(onse) datagrams received: 0 (0 bytes)

# RF packets sent to concentrator: 0 (0 bytes)

# TX errors: 0

##### END #####

Logread INFO (json):
(json): [stat update] {"stat":{"time":"2026-01-14 11:06:09 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:06:39 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:07:09 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:07:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:08:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:08:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:09:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:09:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:10:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:10:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:11:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:11:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:12:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:12:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:13:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:13:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:14:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:14:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:15:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:15:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:16:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:16:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:17:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:17:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:18:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:18:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:19:10 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

(json): [stat update] {"stat":{"time":"2026-01-14 11:19:40 UTC","lati":22.70000,"long":114.24000,"alti":0,"rxnb":0,"rxok":0,"rxfw":0,"ackr":0.0,"dwnb":0,"txnb":0,"pfrm":"LG01/OLG01","mail":"dragino-1ed690@dragino.com","desc":"DESC"}}

