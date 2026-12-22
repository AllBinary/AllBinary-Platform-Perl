# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::layer::RTSLayer2SelectedLogHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::RTSLayer2LogHelper';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::RTSLayer2SelectedLogHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{TRACK_TO_FIRE_OR_MOVE} = "trackTo:fireOrMove";
    $self->{BUILDING_CHASE} = "buildingChase";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::RTSLayer2SelectedLogHelper::instanceC;
}


sub steeringUp {
    my ($self, $pathFindingLayerInterface) = @_;
    return $self->SUPER::steeringUp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::steeringUp');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" steering - Up")), $self, $self->{TRACK_TO_FIRE_OR_MOVE});
}


sub steeringFireOrStop {
    my ($self, $pathFindingLayerInterface) = @_;
    return $self->SUPER::steeringFireOrStop(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::steeringFireOrStop');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" steering - Fire/All Stop")), $self, $self->{TRACK_TO_FIRE_OR_MOVE});
}


sub buildingAbove {
    my ($self, $pathFindingLayerInterface) = @_;
    return $self->SUPER::buildingAbove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::buildingAbove');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" Building Above")), $self, $self->{BUILDING_CHASE});
}


sub buildingChaseLeft {
    my ($self, $pathFindingLayerInterface, $angle) = @_;
    return $self->SUPER::buildingChaseLeft(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::buildingChaseLeft');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" steering - Going Left: ")->appendint($angle)), $self, $self->{BUILDING_CHASE});
}


sub buildingChaseRight {
    my ($self, $pathFindingLayerInterface, $angle) = @_;
    return $self->SUPER::buildingChaseRight(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::buildingChaseRight');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" steering - Going Right: ")->appendint($angle)), $self, $self->{BUILDING_CHASE});
}


sub buildingDown {
    my ($self, $pathFindingLayerInterface) = @_;
    return $self->SUPER::buildingDown(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::buildingDown');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" Building Below")), $self, $self->{BUILDING_CHASE});
}


sub buildingChaseDown {
    my ($self, $pathFindingLayerInterface, $angle) = @_;
    return $self->SUPER::buildingChaseDown(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::buildingChaseDown');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" steering - Going Down: ")->appendint($angle)), $self, $self->{BUILDING_CHASE});
}


sub buildingChaseUp {
    my ($self, $pathFindingLayerInterface, $angle) = @_;
    return $self->SUPER::buildingChaseUp(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::buildingChaseUp');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" steering - Going Up: ")->appendint($angle)), $self, $self->{BUILDING_CHASE});
}


sub buildingLeft {
    my ($self, $pathFindingLayerInterface) = @_;
    return $self->SUPER::buildingLeft(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::buildingLeft');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" Building Left")), $self, $self->{BUILDING_CHASE});
}


sub buildingRight {
    my ($self, $pathFindingLayerInterface) = @_;
    return $self->SUPER::buildingRight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::buildingRight');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($pathFindingLayerInterface->getName())->append(" Building Right")), $self, $self->{BUILDING_CHASE});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::game::layer::RTSLayer2LogHelper ();

1;

