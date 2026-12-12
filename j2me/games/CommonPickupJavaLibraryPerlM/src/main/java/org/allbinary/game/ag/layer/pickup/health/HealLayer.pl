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

package org::allbinary::game::ag::layer::pickup::health::HealLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::AllBinaryLayer','org::allbinary::game::health::HealthVisitorInterface';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, 0, 0), ($java::lang::Object::jloaded{'org::allbinary::view::ViewPosition'} // java::lang::Object::jload('org::allbinary::view::ViewPosition'))->getInstanceD());
        # super(...) made $self above
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub visit {
    my ($self, $healthInterface) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::health::HealthInterface'))) && __PACKAGE__->can('SUPER::visit');
        if ($healthInterface->isAlive()) {
            $healthInterface->healMax();
        } else {
            $self->{logUtil}->putF("Heal attempt on dead: Does not currently occur", $self, "visit");
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::health::HealthInterface ();
use org::allbinary::game::health::HealthVisitorInterface ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::view::ViewPosition ();

1;

