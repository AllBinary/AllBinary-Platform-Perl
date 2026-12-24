# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $capitalEventHandlerArray = [(undef) x (10)];

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


{ # Java static initializer
        for (my $index = ((((scalar(@{$org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory::capitalEventHandlerArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            do { my $ja = $org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory::capitalEventHandlerArray; my $ji = $index; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::capital::event::CapitalEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::capital::event::CapitalEventHandler'))->new() };
        }
}


sub getInstance {
    my ($class, $groupInterface) = @_;
        my $groupId = $groupInterface->getGroupId();
        return $org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory::capitalEventHandlerArray->[$groupId];
}


sub removeAll {
    my ($class) = @_;
        for (my $index = ((((scalar(@{$org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory::capitalEventHandlerArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory::capitalEventHandlerArray->[$index]->removeAllListeners();
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::capital::event::CapitalEventHandler ();

1;

