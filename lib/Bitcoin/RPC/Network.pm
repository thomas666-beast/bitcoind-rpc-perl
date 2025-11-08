package Bitcoin::RPC::Network;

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

sub getnetworkinfo {
    my $self = shift;
    return $self->{rpc}->_call('getnetworkinfo');
}

sub getconnectioncount {
    my $self = shift;
    return $self->{rpc}->_call('getconnectioncount');
}

sub ping {
    my $self = shift;
    return $self->{rpc}->_call('ping');
}

sub getpeerinfo {
    my $self = shift;
    return $self->{rpc}->_call('getpeerinfo');
}

sub addnode {
    my ($self, $node, $command) = @_;
    return $self->{rpc}->_call('addnode', [$node, $command]);
}

sub disconnectnode {
    my ($self, $address, $nodeid) = @_;
    my @params;
    push @params, $address if defined $address;
    push @params, $nodeid if defined $nodeid;
    return $self->{rpc}->_call('disconnectnode', \@params);
}

sub getaddednodeinfo {
    my ($self, $node) = @_;
    return $self->{rpc}->_call('getaddednodeinfo', $node ? [$node] : []);
}

1;
