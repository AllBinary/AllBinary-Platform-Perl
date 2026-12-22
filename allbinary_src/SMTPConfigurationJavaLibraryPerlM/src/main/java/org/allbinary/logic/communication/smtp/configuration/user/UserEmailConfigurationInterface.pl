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

# Java interface
package org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getUserEmailEventsConfigurationInterface {
    my ($self) = @_;
    die "abstract method getUserEmailEventsConfigurationInterface";
}


sub setUserEmailEventsConfigurationInterface {
    my ($self, $emailEventsConfigurationInterface) = @_;
    die "abstract method setUserEmailEventsConfigurationInterface";
}

# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface ();

1;

