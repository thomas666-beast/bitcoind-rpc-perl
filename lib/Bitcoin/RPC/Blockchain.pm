package Bitcoin::RPC::Blockchain;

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

sub getblockchaininfo {
    my $self = shift;
    return $self->{rpc}->_call('getblockchaininfo');
}

sub getblockcount {
    my $self = shift;
    return $self->{rpc}->_call('getblockcount');
}

sub getblockhash {
    my ($self, $height) = @_;
    return $self->{rpc}->_call('getblockhash', [$height]);
}

sub getblock {
    my ($self, $blockhash, $verbosity) = @_;
    $verbosity ||= 1;
    return $self->{rpc}->_call('getblock', [$blockhash, $verbosity]);
}

sub getblockheader {
    my ($self, $blockhash, $verbose) = @_;
    $verbose ||= 1;
    return $self->{rpc}->_call('getblockheader', [$blockhash, $verbose]);
}

sub getchaintips {
    my $self = shift;
    return $self->{rpc}->_call('getchaintips');
}

sub getdifficulty {
    my $self = shift;
    return $self->{rpc}->_call('getdifficulty');
}

sub getmempoolinfo {
    my $self = shift;
    return $self->{rpc}->_call('getmempoolinfo');
}

sub gettxout {
    my ($self, $txid, $n, $include_mempool) = @_;
    $include_mempool ||= 1;
    return $self->{rpc}->_call('gettxout', [$txid, $n, $include_mempool]);
}

sub gettxoutsetinfo {
    my $self = shift;
    return $self->{rpc}->_call('gettxoutsetinfo');
}

sub verifychain {
    my ($self, $checklevel, $nblocks) = @_;
    $checklevel ||= 3;
    $nblocks ||= 6;
    return $self->{rpc}->_call('verifychain', [$checklevel, $nblocks]);
}

1;
