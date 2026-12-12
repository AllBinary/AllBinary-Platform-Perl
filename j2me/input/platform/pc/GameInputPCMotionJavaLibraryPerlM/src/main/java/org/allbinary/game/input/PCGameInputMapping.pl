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

package org::allbinary::game::input::PCGameInputMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::mapping::PersistentInputMapping';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceStrings'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceStrings'))->getInstance()->{SAVED_INPUT_CONFIGURATION_RECORD_ID});
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::init');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{INIT});
        ($java::lang::Object::jloaded{'org::allbinary::game::input::PCKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::PCKeyFactory'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TrackballMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance();
        $self->SUPER::init($abeClientInformation);
        if ($self->getTotalMapped() == 0 || $self->isDefaultNew()) {
            $self->getInputMapping()->addMapping($self->getDefault());
            $self->save($abeClientInformation);
        }
}


sub isDelete {
    my ($self, $input) = @_;
    return $self->SUPER::isDelete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isDelete');
        if (java::lang::Object::jsame($input, ($java::lang::Object::jloaded{'org::allbinary::game::input::PCKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::PCKeyFactory'))->getInstance()->{DEL})
            ) {
            return 1;
        } else {
            return 0;
        }
}


sub isSystemInput {
    my ($self, $input) = @_;
    return $self->SUPER::isSystemInput(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isSystemInput');
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::persistance::GamePersistanceStrings ();
use org::allbinary::game::input::mapping::PersistentInputMapping ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::TrackballMotionGestureFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::game::input::PCKeyFactory ();

1;

