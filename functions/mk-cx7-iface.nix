{
  ifaceName,
  ifaceMACAddress,
  ifaceAddress,
}:

{
  matchConfig = {
    Name = ifaceName;
    MACAddress = ifaceMACAddress;
  };
  address = [ ifaceAddress ];
  networkConfig = {
    DHCP = "no";
    IPv6AcceptRA = false;
    LinkLocalAddressing = "no";
  };
  linkConfig = {
    MTUBytes = "1500";
    RequiredForOnline = "no";
  };
}
