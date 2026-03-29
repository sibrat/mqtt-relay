# mqtt-relay
Simple but working MQTT messages relay.

This script connects to remote mqtt server, subscribes to choosen topic and relays all messages to local mqtt server. Relaying is unidirectional.

# Installation

Script is intended to run inside Alpine linux container so there is steps to install and run it:

```
apk add perl
apk add perl-net-mqtt-simple
cd /opt
git clone https://github.com/sibrat/mqtt-relay.git
cd mqtt-relay
cp init.d/mqtt-relay /etc/init.d/
rc-update add mqtt-relay

```

# Configuration

Just change variables in the begginig of script, their names is self-explanatory.

# Run script

```
rc-service mqtt-relay start
```
