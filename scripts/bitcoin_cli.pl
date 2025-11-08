#!/usr/bin/env perl

use strict;
use warnings;
use FindBin;
use lib "$FindBin::Bin/../lib";
use Bitcoin::RPC;

my $bitcoin = Bitcoin::RPC->new(
    host     => '127.0.0.1',
    port     => 18443,
    user     => 'your_rpc_user',
    password => 'your_rpc_password',
);

# Get basic info
print "=== Bitcoin Node Info ===\n";
my $info = $bitcoin->control->getmemoryinfo;
print "Used: $info->{locked}{used}\n";
print "Free: $info->{locked}{free}\n";

print "\n";

# Get blockchain info
my $blockchain_info = $bitcoin->blockchain->getblockchaininfo;
print "Chain: $blockchain_info->{chain}\n";
print "Best Block Hash: $blockchain_info->{bestblockhash}\n";

print "\n";

# Get wallet balance
$bitcoin->set_path('/wallet/james');
my $balance = $bitcoin->wallet->getbalance;
printf "Wallet Balance: %.8f BTC\n", $balance;
