package Bitcoin::RPC::Mining;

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

sub getblocktemplate {
    my ($self, $template_request) = @_;
    return $self->{rpc}->_call('getblocktemplate', $template_request ? [$template_request] : []);
}

sub getmininginfo {
    my $self = shift;
    return $self->{rpc}->_call('getmininginfo');
}

sub getnetworkhashps {
    my ($self, $nblocks, $height) = @_;
    $nblocks ||= 120;
    my @params = ($nblocks);
    push @params, $height if defined $height;
    return $self->{rpc}->_call('getnetworkhashps', \@params);
}

sub prioritisetransaction {
    my ($self, $txid, $dummy, $fee_delta) = @_;
    return $self->{rpc}->_call('prioritisetransaction', [$txid, $dummy, $fee_delta]);
}

sub submitblock {
    my ($self, $hexdata, $dummy) = @_;
    my @params = ($hexdata);
    push @params, $dummy if defined $dummy;
    return $self->{rpc}->_call('submitblock', \@params);
}

1;
