#!/usr/bin/perl
use warnings;
use strict;
use autodie;
use Net::MQTT::Simple;
##### Configuration Variables ########
my $mqttHost = 'mqtt.host.com';
my $mqttUser = '';
my $mqttPwd = '';
my $mqttRoot = 'some/topic/#';

my $myHost = 'local-mqtt-server.lan';
my $myUser = 'localUser';
my $myPwd = 'testPasswd';
######################################

$ENV{MQTT_SIMPLE_ALLOW_INSECURE_LOGIN} = 1;

my $mqtt = Net::MQTT::Simple->new($mqttHost);
if($mqttUser and $mqttPwd) {
    $mqtt->login($mqttUser, $mqttPwd);
}

my $myMQTT = Net::MQTT::Simple->new($myHost);
if($myUser and $myPwd) {
    login($myUser, $myPwd);
}

$mqtt->run($mqttRoot, sub {
    my ($topic, $message) = @_;
#    print "Topic: $topic - $message\n";
    $myMQTT->retain($topic => $message);
});
$mqtt->disconnect();
$myMQTT->disconnect();
