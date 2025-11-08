package Bitcoin::RPC;

use strict;
use warnings;
use LWP::UserAgent;
use HTTP::Request;
use JSON::XS;
use MIME::Base64;
use Try::Tiny;
use Bitcoin::RPC::Control;
use Bitcoin::RPC::Wallet;
use Bitcoin::RPC::RawTransactions;
use Bitcoin::RPC::Blockchain;
use Bitcoin::RPC::Mining;
use Bitcoin::RPC::Network;
use Bitcoin::RPC::Generating;
use Bitcoin::RPC::Util;

our $VERSION = '1.00';

sub new {
    my ($class, %params) = @_;
    
    my $self = {
        host     => $params{host}     || '127.0.0.1',
        port     => $params{port}     || 8332,
        user     => $params{user}     || '',
        password => $params{password} || '',
        path     => $params{path}     || '',
        ssl      => $params{ssl}      || 0,
        timeout  => $params{timeout}  || 30,
        url      => '',
    };
    
    my $protocol = $self->{ssl} ? 'https' : 'http';
    $self->{url} = "$protocol://$self->{host}:$self->{port}";

    if ($self->{path} ne '') {
        $self->{url} = "$protocol://$self->{host}:$self->{port}$self->{path}";
    }
    
    # Load submodules
    $self->{control}         = Bitcoin::RPC::Control->new($self);
    $self->{wallet}          = Bitcoin::RPC::Wallet->new($self);
    $self->{rawtransactions} = Bitcoin::RPC::RawTransactions->new($self);
    $self->{blockchain}      = Bitcoin::RPC::Blockchain->new($self);
    $self->{mining}          = Bitcoin::RPC::Mining->new($self);
    $self->{network}         = Bitcoin::RPC::Network->new($self);
    $self->{generating}      = Bitcoin::RPC::Generating->new($self);
    $self->{util}            = Bitcoin::RPC::Util->new($self);
    
    bless $self, $class;
    return $self;
}

sub _call {
    my ($self, $method, $params) = @_;
    
    $params ||= [];
    
    my $request = {
        jsonrpc => '1.0',
        method  => $method,
        params  => $params,
        id      => 'perl_client',
    };
    
    my $json_request = encode_json($request);
    
    my $ua = LWP::UserAgent->new;
    $ua->timeout($self->{timeout});
    $ua->ssl_opts(verify_hostname => 0) if $self->{ssl};
    
    my $req = HTTP::Request->new('POST', $self->{url});
    $req->header('Content-Type' => 'text/plain');
    $req->header('Authorization' => 'Basic ' . encode_base64("$self->{user}:$self->{password}"));
    $req->content($json_request);
    
    my $res = $ua->request($req);

    print("$self->{url}\n");
    
    unless ($res->is_success) {
        die "HTTP Error: " . $res->content;
    }
    
    my $response = decode_json($res->content);
    
    if ($response->{error}) {
        die "Bitcoin RPC Error: " . $response->{error}{message} . " (code: $response->{error}{code})";
    }
    
    return $response->{result};
}

sub set_path {
    my ($self, $path) = @_;

    $self->{path} = $path;

    if ($path ne '') {
        $self->{url} = "$self->{url}$self->{path}";
    }
}

# Accessor methods for submodules
sub control         { return shift->{control} }
sub wallet          { return shift->{wallet} }
sub rawtransactions { return shift->{rawtransactions} }
sub blockchain      { return shift->{blockchain} }
sub mining          { return shift->{mining} }
sub network         { return shift->{network} }
sub generating      { return shift->{generating} }
sub util            { return shift->{util} }

1;