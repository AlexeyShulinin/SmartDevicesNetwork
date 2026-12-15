insert into Devices(Name, Type, Status, LastActive, IpAddress, FirmwareVersion, BatteryLevel)
values ('Router (root)', 'router', 'online', getdate(), '192.168.0.1', 'CT500MX500SSD1M3CR', null),
       ('Switch 1', 'switch', 'online', getdate(), '192.168.0.10', 'CT100MX500SSD1M3CR', null),
	   ('Switch 2', 'switch', 'online', getdate(), '192.168.0.20', 'CT101MX500SSD1M3CR', null),
		('Laptop HP Pavilion', 'laptop', 'online', getdate(), '192.168.0.11', 'LT500MX500SSD1M3CR', 100),
		('Laptop HP Probook', 'laptop', 'online', getdate(), '192.168.0.12', 'LT500MX500SSD1M3RR', 88),
		('IPhone Alexey', 'end device', 'online', getdate(), '192.168.0.21', 'LT500MX500SSD1M3GR', 50)

insert into NetworkLinks(SourceId, TargetId, LinkType) 
values (1, 2, 'direct connect'),
		(1, 3, 'direct connect'),
		(2, 4, 'wi-fi'),
		(2, 5, 'wi-fi'),
		(3, 6, 'wi-fi')