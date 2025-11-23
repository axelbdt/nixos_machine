{ services = {
    getty.autologinUser = "root";
    caddy = {
        enable = true;
        virtualHosts."nixosvm.local".extraConfig = ''
            header Content-Type text/html
            respond <<HTML
            <html>
                <head><title>Foo</title></head>
                <body>Foo</body>
            </html>
            HTML 200
        '';
    };
};
  
    networking.firewall.allowedTCPPorts = [ 80 443 ];
    virtualisation.forwardPorts = [
        { from = "host"; guest.port = 80; host.port = 8080; }
        { from = "host"; guest.port = 443; host.port = 8443; }
    ];
    system.stateVersion = "25.05";
}
