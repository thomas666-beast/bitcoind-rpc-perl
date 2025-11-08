use strict;
use warnings;
use 5.008001;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME          => 'Bitcoin::RPC',
    VERSION_FROM  => 'lib/Bitcoin/RPC.pm',
    PREREQ_PM     => {
        'LWP::UserAgent' => 0,
        'HTTP::Request'  => 0,
        'JSON::XS'       => 0,
        'MIME::Base64'   => 0,
        'Try::Tiny'      => 0,
    },
    ABSTRACT => 'Perl client for Bitcoin JSON-RPC API',
    AUTHOR   => 'Thomas-Beast-666',
);
