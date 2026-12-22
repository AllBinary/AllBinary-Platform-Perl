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

package org::allbinary::game::layer::RTSLayerSelectedLogHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::RTSLayerLogHelper';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::RTSLayerSelectedLogHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{positionStrings} = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
    $self->{TRACKTO_TURNTO} = "trackTo:turnTo";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::RTSLayerSelectedLogHelper::instanceC;
}


sub setClosestGeographicMapCellHistory {
    my ($self, $associatedAdvancedRTSGameLayer, $pathsList) = @_;
    return $self->SUPER::setClosestGeographicMapCellHistory(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setClosestGeographicMapCellHistory');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START});
        $stringBuffer->appendint($pathsList->size());
        $stringBuffer->append(" -> ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($pathsList));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: setClosestGeographicMapCellHistory");
}


sub trackTo {
    my ($self, $associatedAdvancedRTSGameLayer, $nextUnvisitedPathGeographicMapCellPosition, $dx, $dy, $reason) = @_;
    return $self->SUPER::trackTo(@_[1..$#_]) if (@_ != 6 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::trackTo');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($nextUnvisitedPathGeographicMapCellPosition));
        $stringBuffer->append($self->{positionStrings}->{DX_LABEL});
        $stringBuffer->appendint($dx);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{positionStrings}->{DY_LABEL});
        $stringBuffer->appendint($dy);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($reason);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: trackTo");
}


sub turnTo {
    my ($self, $associatedAdvancedRTSGameLayer, $dx, $dy, $angleInfo, $angle, $movementAngle, $evading, $targetAngle) = @_;
    return $self->SUPER::turnTo(@_[1..$#_]) if (@_ != 9 || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::math::AngleInfo')) || (defined($_[6]) && !UNIVERSAL::isa($_[6], 'org::allbinary::math::NamedAngle'))) && __PACKAGE__->can('SUPER::turnTo');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" steering - ");
        $stringBuffer->append($self->{positionStrings}->{DX_LABEL});
        $stringBuffer->appendint($dx);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{positionStrings}->{DY_LABEL});
        $stringBuffer->appendint($dy);
        $stringBuffer->append(" angle: ");
        $stringBuffer->appendint($angle);
        $stringBuffer->append(" movementAngle: ");
        $stringBuffer->append($movementAngle->{name});
        $stringBuffer->append($self->{commonSeps}->{FORWARD_SLASH});
        $stringBuffer->appendshort($movementAngle->getValue());
        if (defined($angleInfo)) {
            my $angleIncrement = $angleInfo->getAngleIncrementInfo()->getAngleIncrement();
            $stringBuffer->append(" angleIncrement: ");
            $stringBuffer->appendshort($angleIncrement);
        }
        $stringBuffer->append(" Evading: ");
        $stringBuffer->appendboolean($evading);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{TRACKTO_TURNTO});
}


sub doneMoving {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::doneMoving(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::doneMoving');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - done moving 0,0")), $self, $self->{TRACKTO_TURNTO});
}


sub closeEnough {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::closeEnough(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::closeEnough');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - close enough")), $self, $self->{TRACKTO_TURNTO});
}


sub movingLeft {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::movingLeft(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::movingLeft');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - allow movingLeft")), $self, $self->{TRACKTO_TURNTO});
}


sub movingRight {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::movingRight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::movingRight');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - allow movingRight")), $self, $self->{TRACKTO_TURNTO});
}


sub movingUp {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::movingUp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::movingUp');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - allow movingUp")), $self, $self->{TRACKTO_TURNTO});
}


sub movingDown {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::movingDown(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::movingDown');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - allow movingDown")), $self, $self->{TRACKTO_TURNTO});
}


sub currentMoveEnded {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::currentMoveEnded(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::currentMoveEnded');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle")), $self, $self->{TRACKTO_TURNTO});
}


sub evade {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::evade(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::evade');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - evade")), $self, $self->{TRACKTO_TURNTO});
}


sub rotateLeft {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::rotateLeft(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::rotateLeft');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - rotating left")), $self, $self->{TRACKTO_TURNTO});
}


sub rotateRight {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::rotateRight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::rotateRight');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - rotating right")), $self, $self->{TRACKTO_TURNTO});
}


sub handle {
    my ($self, $associatedAdvancedRTSGameLayer, $movementAngle) = @_;
    return $self->SUPER::handle(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::math::NamedAngle'))) && __PACKAGE__->can('SUPER::handle');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - movementAngle: ")->append($movementAngle->{name})->append($self->{commonSeps}->{FORWARD_SLASH})->appendshort($movementAngle->getValue())), $self, $self->{TRACKTO_TURNTO});
}


sub noRotation {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::noRotation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::noRotation');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" steering - Do not rotate")), $self, $self->{TRACKTO_TURNTO});
}


sub notOnPath {
    my ($self, $associatedAdvancedRTSGameLayer, $geographicMapCellHistory, $currentGeographicMapCellPosition, $pathList) = @_;
    return $self->SUPER::notOnPath(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellHistory')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::notOnPath');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->appendint($geographicMapCellHistory->getTotalVisited())->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($stringUtil->toString($currentGeographicMapCellPosition))->append(" - trying to move but not on path: ")->append($stringUtil->toString($pathList))), $self, "turnTo");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::math::NamedAngle ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::RTSLayerLogHelper ();

1;

