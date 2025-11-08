package Bitcoin::RPC::Wallet;

use strict;
use warnings;
use JSON;


sub new {
    my ($class, $rpc) = @_;
    my $self = {
        rpc => $rpc,
    };
    bless $self, $class;
    return $self;
}

sub getbalance {
    my ($self, $dummy, $minconf, $include_watchonly, $avoid_reuse) = @_;
    $dummy ||= '*';
    $minconf ||= 0;
    $include_watchonly ||= JSON::true;
    $avoid_reuse ||= JSON::false;
    return $self->{rpc}->_call('getbalance', [$dummy, $minconf, $include_watchonly, $avoid_reuse]);
}

sub getnewaddress {
    my ($self, $label, $address_type) = @_;
    my @params;
    push @params, $label if defined $label;
    push @params, $address_type if defined $address_type;
    return $self->{rpc}->_call('getnewaddress', \@params);
}

sub getaddressesbylabel {
    my ($self, $label) = @_;
    return $self->{rpc}->_call('getaddressesbylabel', [$label]);
}

sub sendtoaddress {
    my ($self, $address, $amount, $comment, $comment_to, $subtractfeefromamount, $replaceable, $conf_target, $estimate_mode) = @_;
    my @params = ($address, sprintf('%.8f', $amount));
    push @params, $comment if defined $comment;
    push @params, $comment_to if defined $comment_to;
    push @params, $subtractfeefromamount if defined $subtractfeefromamount;
    push @params, $replaceable if defined $replaceable;
    push @params, $conf_target if defined $conf_target;
    push @params, $estimate_mode if defined $estimate_mode;
    return $self->{rpc}->_call('sendtoaddress', \@params);
}

sub listtransactions {
    my ($self, $label, $count, $skip, $include_watchonly) = @_;
    $label ||= '*';
    $count ||= 10;
    $skip ||= 0;
    $include_watchonly ||= 0;
    return $self->{rpc}->_call('listtransactions', [$label, $count, $skip, $include_watchonly]);
}

sub gettransaction {
    my ($self, $txid, $include_watchonly) = @_;
    $include_watchonly ||= 0;
    return $self->{rpc}->_call('gettransaction', [$txid, $include_watchonly]);
}

sub listunspent {
    my ($self, $minconf, $maxconf, $addresses, $include_unsafe, $query_options) = @_;
    $minconf ||= 1;
    $maxconf ||= 9999999;
    $include_unsafe ||= 1;
    
    my @params = ($minconf, $maxconf);
    push @params, $addresses if defined $addresses;
    push @params, $include_unsafe;
    push @params, $query_options if defined $query_options;
    
    return $self->{rpc}->_call('listunspent', \@params);
}

sub walletpassphrase {
    my ($self, $passphrase, $timeout) = @_;
    return $self->{rpc}->_call('walletpassphrase', [$passphrase, $timeout]);
}

sub walletlock {
    my $self = shift;
    return $self->{rpc}->_call('walletlock');
}

1;
