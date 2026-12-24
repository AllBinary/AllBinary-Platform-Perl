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

package org::allbinary::logic::math::vector::Vertex;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{x} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
    $self->{y} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
    $self->{z} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $positionStrings = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
        $stringBuffer->append($positionStrings->{X_LABEL});
        $stringBuffer->append(java::lang::Object::jstring($self->{x}));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($positionStrings->{Y_LABEL});
        $stringBuffer->append(java::lang::Object::jstring($self->{y}));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($positionStrings->{Z_LABEL});
        $stringBuffer->append(java::lang::Object::jstring($self->{z}));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

