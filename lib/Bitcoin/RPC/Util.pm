package Bitcoin::RPC::Util;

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

sub validateaddress {
    my ($self, $address) = @_;
    return $self->{rpc}->_call('validateaddress', [$address]);
}

sub createmultisig {
    my ($self, $nrequired, $keys, $address_type) = @_;
    my @params = ($nrequired, $keys);
    push @params, $address_type if defined $address_type;
    return $self->{rpc}->_call('createmultisig', \@params);
}

sub estimatefee {
    my ($self, $nblocks) = @_;
    return $self->{rpc}->_call('estimatefee', [$nblocks]);
}

sub estimatesmartfee {
    my ($self, $conf_target, $estimate_mode) = @_;
    $estimate_mode ||= 'CONSERVATIVE';
    return $self->{rpc}->_call('estimatesmartfee', [$conf_target, $estimate_mode]);
}

sub signmessagewithprivkey {
    my ($self, $privkey, $message) = @_;
    return $self->{rpc}->_call('signmessagewithprivkey', [$privkey, $message]);
}

sub verifymessage {
    my ($self, $address, $signature, $message) = @_;
    return $self->{rpc}->_call('verifymessage', [$address, $signature, $message]);
}

1;
