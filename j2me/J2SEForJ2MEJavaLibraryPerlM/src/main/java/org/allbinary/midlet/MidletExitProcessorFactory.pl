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

package org::allbinary::midlet::MidletExitProcessorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::midlet::MidletExitProcessorFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::midlet::MidletExitProcessorFactory::instance;
}


sub getExitInstance {
    my ($self, $midlet) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::AppletUtil'} // java::lang::Object::jload('org::allbinary::AppletUtil'))->isAppletLoader($midlet) || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME()) {
            return ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletExitProcessor'} // java::lang::Object::jload('org::allbinary::midlet::MidletExitProcessor'))->new($midlet);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::midlet::MIDlet ();
# lazy: use org::allbinary::AppletUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::midlet::MidletExitProcessor ();

1;

