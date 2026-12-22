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
package org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



# throws Exception
sub write {
    my ($self) = @_;
    die "abstract method write";
}


sub getContextConfigurationInterface {
    my ($self) = @_;
    die "abstract method getContextConfigurationInterface";
}


sub setContextConfigurationInterface {
    my ($self, $contextConfigurationInterface) = @_;
    die "abstract method setContextConfigurationInterface";
}

# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterface ();

1;

