#!/usr/bin/env bash

SRVPORT=4499

while true; do
    (
        printf 'HTTP/1.1 200 OK\r\n'
        printf 'Content-Type: text/html\r\n'
        printf 'Connection: close\r\n\r\n'
        printf '<html><body><pre>%s</pre></body></html>\n' "$(cowsay "$(fortune)")"
    ) | nc -l -p "$SRVPORT"

    sleep 0.1
done