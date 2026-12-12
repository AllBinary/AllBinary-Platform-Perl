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

package org::allbinary::animation::TimedVectorAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::VectorAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{timeElapsedHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(200);
}


sub new {
    my ($class, $currentPoints, $basicColor, $animationBehavior) = @_;
    my $self = $class->SUPER::new($currentPoints, $basicColor, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        if ($self->{timeElapsedHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
            $self->SUPER::nextFrame();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::animation::VectorAnimation ();

1;

