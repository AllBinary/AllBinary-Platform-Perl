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

package org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("None");
    $self->{VOICE} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("Voice");
    $self->{RETINAL} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("Retinal");
    $self->{IMAGE} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("Image");
    $self->{DNA} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("DNA");
    $self->{PRINT} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("Print");
    $self->{CHIP} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::AuthorizationType'))->new("Chip");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::money::payment::types::AuthorizationTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::AuthorizationType ();

1;

