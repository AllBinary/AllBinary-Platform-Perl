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

package org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventListenerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($class, $abeClientInformation, $userEmailEventConfigurationInterface, $userInterface) = @_;
        my $params = [(undef) x (1)];
        my $classes = [(undef) x (1)];
        $classes->[0] = ($java::lang::Object::jloaded{'org::allbinary::business::user::UserInterface'} // java::lang::Object::jload('org::allbinary::business::user::UserInterface'));
        $params->[0] = $userInterface;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getInstance($abeClientInformation, $userEmailEventConfigurationInterface->getEventListenerClassPath(), $classes, $params);
}

use java::lang::Object ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface ();
# lazy: use org::allbinary::logic::system::loader::AbeFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();

1;

