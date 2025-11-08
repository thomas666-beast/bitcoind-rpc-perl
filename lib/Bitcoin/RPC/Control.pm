package Bitcoin::RPC::Control;

use strict;
use warnings;

sub new {
    my ($class, $rpc) = @_;
    my $self = {
        rpc => $rpc,
    };
    bless $self, $class;
    return $self;
}

sub help {
    my ($self, $command) = @_;
    return $self->{rpc}->_call('help', $command ? [$command] : []);
}

sub stop {
    my $self = shift;
    return $self->{rpc}->_call('stop');
}

sub uptime {
    my $self = shift;
    return $self->{rpc}->_call('uptime');
}

sub getmemoryinfo {
    my $self = shift;
    return $self->{rpc}->_call('getmemoryinfo');
}

sub getrpcinfo {
    my $self = shift;
    return $self->{rpc}->_call('getrpcinfo');
}

1;
