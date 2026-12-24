#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::logic::java::jar::JarUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{jarURL} = undef unless exists $self->{jarURL};
}


sub new {
    my ($class, $jarURL) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{jarURL} = $jarURL;
    return $self;
}


sub show {
    my ($self) = @_;
        my $cache = [(0) x (1024)];
        try {
            my $conn = $self->{jarURL}->openConnection();
            my $jis = 'java::util::jar::JarInputStream'->new($conn->getInputStream());
            while (1) {
                my $entry = $jis->getNextJarEntry();
                if (defined($entry)) {
                    if (!($entry->isDirectory())) {
                        my $offset = 0;
                        my $i = 0;
                        while ((($i = $jis->read($cache, $offset, ((((scalar(@{$cache}) - $offset) & 4294967295) ^ 2147483648) - 2147483648)))) != -1) {
                            $offset = (((($offset + ($i)) & 4294967295) ^ 2147483648) - 2147483648);
                            if ($offset >= scalar(@{$cache})) {
                                my $newcache = [(0) x (((((scalar(@{$cache}) + 1024) & 4294967295) ^ 2147483648) - 2147483648))];
                                java::lang::System::arraycopy($cache, 0, $newcache, 0, scalar(@{$cache}));
                                $cache = $newcache;
                            }
                        }
                        my $tmp = [(0) x ($offset)];
                        java::lang::System::arraycopy($cache, 0, $tmp, 0, $offset);
                        print($entry->getName(), "\n");
                    }
                } else {
                    last;
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException')) { my $ex = $jexception;
            print(STDERR $ex, "\n");
            java::lang::Throwable::jwrap($ex)->printStackTrace();
            } else { die $jexception; }}
}


# throws Exception
sub main {
    my ($class, $args) = @_;
        'org::allbinary::logic::java::jar::JarUtil'->new('java::net::URL'->new("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar"))->show();
}

use java::lang::Object ();
# use java::io::IOException ();
# use java::net::URL ();
# use java::net::URLConnection ();
# use java::util::jar::JarEntry ();
# use java::util::jar::JarInputStream ();
use java::lang::System ();

1;

