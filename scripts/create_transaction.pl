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

# Create a new address
my $address = $bitcoin->wallet->getnewaddress('test');
print "New address: $address\n";

# List unspent outputs
my $unspent = $bitcoin->wallet->listunspent;
print "Unspent outputs: " . scalar(@$unspent) . "\n";

# Send to address (example - uncomment to use)
# my $txid = $bitcoin->wallet->sendtoaddress('1A1zP1eP5QGefi2DMPTfTL5SLmv7DivfNa', 0.001);
# print "Transaction ID: $txid\n";
