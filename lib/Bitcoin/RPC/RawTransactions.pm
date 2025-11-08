package Bitcoin::RPC::RawTransactions;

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

sub createrawtransaction {
    my ($self, $inputs, $outputs, $locktime, $replaceable) = @_;
    my @params = ($inputs, $outputs);
    push @params, $locktime if defined $locktime;
    push @params, $replaceable if defined $replaceable;
    return $self->{rpc}->_call('createrawtransaction', \@params);
}

sub decoderawtransaction {
    my ($self, $hexstring, $iswitness) = @_;
    $iswitness ||= 0;
    return $self->{rpc}->_call('decoderawtransaction', [$hexstring, $iswitness]);
}

sub signrawtransactionwithwallet {
    my ($self, $hexstring, $prevtxs, $sighashtype) = @_;
    my @params = ($hexstring);
    push @params, $prevtxs if defined $prevtxs;
    push @params, $sighashtype if defined $sighashtype;
    return $self->{rpc}->_call('signrawtransactionwithwallet', \@params);
}

sub sendrawtransaction {
    my ($self, $hexstring, $maxfeerate) = @_;
    $maxfeerate ||= 0;
    return $self->{rpc}->_call('sendrawtransaction', [$hexstring, $maxfeerate]);
}

sub getrawtransaction {
    my ($self, $txid, $verbose, $blockhash) = @_;
    $verbose ||= 0;
    my @params = ($txid, $verbose);
    push @params, $blockhash if defined $blockhash;
    return $self->{rpc}->_call('getrawtransaction', \@params);
}

sub analyzepsbt {
    my ($self, $psbt) = @_;
    return $self->{rpc}->_call('analyzepsbt', [$psbt]);
}

sub combinepsbt {
    my ($self, $psbts) = @_;
    return $self->{rpc}->_call('combinepsbt', $psbts);
}

1;
