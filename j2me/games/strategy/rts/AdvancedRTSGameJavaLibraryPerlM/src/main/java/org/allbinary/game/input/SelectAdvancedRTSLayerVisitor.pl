# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::input::SelectAdvancedRTSLayerVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::visitor::Visitor';


sub _init_fields {
    my ($self) = @_;
    $self->{selectedRTSLayersPlayerGameInput} = undef unless exists $self->{selectedRTSLayersPlayerGameInput};
}


sub new {
    my ($class, $selectedRTSLayersPlayerGameInput) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{selectedRTSLayersPlayerGameInput} = $selectedRTSLayersPlayerGameInput;
    return $self;
}


sub visit {
    my ($self, $anyType) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::visit');
        my $selectedLayer = $anyType;
        if (!java::lang::Object::jsame($selectedLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && $selectedLayer->getType() == ($java::lang::Object::jloaded{'org::allbinary::game::layer::building::BuildingLayer'} // java::lang::Object::jload('org::allbinary::game::layer::building::BuildingLayer'))->getStaticType()) {
            my $rtsGameLayer = $selectedLayer;
            my $assignWaypointsUtil = ($java::lang::Object::jloaded{'org::allbinary::game::input::form::AssignWaypointsUtil'} // java::lang::Object::jload('org::allbinary::game::input::form::AssignWaypointsUtil'))->getInstance();
            my $list = $self->{selectedRTSLayersPlayerGameInput}->getSelectedBasicArrayList();
            my $currentRTSLayer = undef;
            my $unitLayer = undef;
            for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                $currentRTSLayer = $list->get($index);
                if ($currentRTSLayer->getType() == ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitLayer'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitLayer'))->getStaticType()) {
                    $unitLayer = $currentRTSLayer;
                    $unitLayer->setParentLayer($rtsGameLayer);
                    $assignWaypointsUtil->set($unitLayer, $rtsGameLayer);
                }
            }
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::form::AssignWaypointsUtil ();
# lazy: use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::building::BuildingLayer ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::game::layer::unit::UnitLayer ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::logic::util::visitor::Visitor ();

1;

