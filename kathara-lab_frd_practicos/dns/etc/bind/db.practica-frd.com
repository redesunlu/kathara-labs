$TTL    60000
@               IN      SOA     dns1.practica-frd.com.    root.dns1.practica-frd.com. (
                        20270508 ; serial
                        28 ; refresh
                        14 ; retry
                        3600000 ; expire
                        0 ; negative cache ttl
                        )
@               IN      NS      dns1.practica-frd.com.
dns1            IN      A       10.4.11.200

proxy           IN      A       10.4.11.201
datos           IN      A       10.4.11.202
mail            IN      A       10.4.11.205
@               IN      MX      10      mail1.practica-frd.com.
@               IN      MX      20      mail2.practica-frd.com.
mail1           IN      A       10.4.11.203
mail2           IN      A       10.4.11.204
dns             IN      AAAA    2001:db8::8
www             IN      CNAME   proxy.practica-frd.com.
