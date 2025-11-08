package Bitcoin::RPC::Generating;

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

sub generate {
    my ($self, $nblocks, $maxtries) = @_;
    $maxtries ||= 1000000;
    return $self->{rpc}->_call('generate', [$nblocks, $maxtries]);
}

sub generatetoaddress {
    my ($self, $nblocks, $address, $maxtries) = @_;
    $maxtries ||= 1000000;
    return $self->{rpc}->_call('generatetoaddress', [$nblocks, $address, $maxtries]);
}

1;
