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

package org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::CollidableCompositeLayer','org::allbinary::game::combat::destroy::DestroyableInterface','org::allbinary::game::combat::damage::DamageableInterface','org::allbinary::game::layer::pickup::PickupCompositeInterface','org::allbinary::game::layer::special::SpecialGameInputInterface';

tie our $NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };
our $READYFOREXPLOSION = "ReadyForExplosion: ";

sub _init_fields {
    my ($self) = @_;
    $self->{groupInterface} = undef unless exists $self->{groupInterface};
    $self->{readyForExplosion} = 0 unless exists $self->{readyForExplosion};
    $self->{initWidth} = 0 unless exists $self->{initWidth};
    $self->{initHeight} = 0 unless exists $self->{initHeight};
    $self->{initX} = 0 unless exists $self->{initX};
    $self->{initY} = 0 unless exists $self->{initY};
    $self->{initZ} = 0 unless exists $self->{initZ};
    $self->{partInterfaceArrayP} = ($java::lang::Object::jloaded{'org::allbinary::game::part::PartInterfaceUtil'} // java::lang::Object::jload('org::allbinary::game::part::PartInterfaceUtil'))->getZeroArray();
    $self->{pickupBehavior} = undef unless exists $self->{pickupBehavior};
    $self->{allBinaryGameLayerManagerP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance();
    $self->{isDraggable} = 0;
    $self->{isDragged} = 0;
    $self->{isDropped} = 0;
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'->new(($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance()->{NONE_ARRAY}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')), ($org::allbinary::view::ViewPositionBase::NULL_VIEW_POSITION // java::lang::Object::jstatic('org::allbinary::view::ViewPositionBase', 'NULL_VIEW_POSITION')));
        }
        return $org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER;
}


sub new {
    my ($class, $groupInterface, $name, $layerInfo, $viewPosition) = @_;
    @{$java::lang::Object::jpre{$class}}{'readyForExplosion', 'initWidth', 'initHeight', 'initX', 'initY', 'initZ', 'isDraggable', 'isDragged', 'isDropped'} = (0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($name, $layerInfo, $viewPosition, ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'))->getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self->{initWidth} = $layerInfo->getWidth();
        $self->{initHeight} = $layerInfo->getHeight();
        $self->{groupInterface} = $groupInterface;
        $self->{pickupBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickupBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickupBehavior'))->getNullInstance();
    return $self;
}


# throws Exception
sub initPosition {
    my ($self) = @_;
    return $self->SUPER::initPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initPosition');
        $self->setPosition($self->{initX}, $self->{initY}, $self->{initZ});
}


# throws Exception
sub initPositionXYZ {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::initPositionXYZ(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::initPositionXYZ');
        $self->{initX} = $x;
        $self->{initY} = $y;
        $self->{initZ} = $z;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
}


# throws Exception
sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub getDamage {
    my ($self, $damageType) = @_;
    return $self->SUPER::getDamage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamage');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub getGroupInterface {
    my ($self) = @_;
    return $self->SUPER::getGroupInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGroupInterface');
        return $self->{groupInterface};
}


sub setGroupInterface {
    my ($self, $teamInterface) = @_;
    return $self->SUPER::setGroupInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGroupInterface');
        $self->{groupInterface} = $teamInterface;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->{allBinaryGameLayerManagerP} = $allBinaryGameLayerManager;
        if (!defined($self->{allBinaryGameLayerManagerP})) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
}


sub isReadyForExplosion {
    my ($self) = @_;
    return $self->SUPER::isReadyForExplosion(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isReadyForExplosion');
        return $self->{readyForExplosion};
}


sub setReadyForExplosion {
    my ($self, $isReadyForExplosion) = @_;
    return $self->SUPER::setReadyForExplosion(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setReadyForExplosion');
        $self->{readyForExplosion} = $isReadyForExplosion;
}


sub getInitWidth {
    my ($self) = @_;
    return $self->SUPER::getInitWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitWidth');
        return $self->{initWidth};
}


sub getInitHeight {
    my ($self) = @_;
    return $self->SUPER::getInitHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitHeight');
        return $self->{initHeight};
}


sub getInitX {
    my ($self) = @_;
    return $self->SUPER::getInitX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitX');
        return $self->{initX};
}


sub getInitY {
    my ($self) = @_;
    return $self->SUPER::getInitY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitY');
        return $self->{initY};
}


# throws Exception
sub up {
    my ($self) = @_;
    return $self->SUPER::up(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::up');
}


# throws Exception
sub down {
    my ($self) = @_;
    return $self->SUPER::down(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::down');
}


# throws Exception
sub right {
    my ($self) = @_;
    return $self->SUPER::right(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::right');
}


# throws Exception
sub left {
    my ($self) = @_;
    return $self->SUPER::left(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::left');
}


# throws Exception
sub strafeLeft {
    my ($self) = @_;
    return $self->SUPER::strafeLeft(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::strafeLeft');
}


# throws Exception
sub strafeRight {
    my ($self) = @_;
    return $self->SUPER::strafeRight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::strafeRight');
}


# throws Exception
sub fire {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::fire(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::fire');
}


# throws Exception
sub special1 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special1(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special1');
}


# throws Exception
sub special2 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special2(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special2');
}


# throws Exception
sub special3 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special3(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special3');
}


# throws Exception
sub special4 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special4(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special4');
}


# throws Exception
sub special5 {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::special5(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::special5');
}


# throws Exception
sub upAnalog {
    my ($self, $yAnalogValue) = @_;
    return $self->SUPER::upAnalog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::upAnalog');
}


# throws Exception
sub downAnalog {
    my ($self, $yAnalogValue) = @_;
    return $self->SUPER::downAnalog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::downAnalog');
}


# throws Exception
sub rightAnalog {
    my ($self, $xAnalogValue) = @_;
    return $self->SUPER::rightAnalog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::rightAnalog');
}


# throws Exception
sub leftAnalog {
    my ($self, $xAnalogValue) = @_;
    return $self->SUPER::leftAnalog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::leftAnalog');
}


# throws Exception
sub rightTrigger {
    my ($self, $layerManager, $gameKeyEvent, $xAnalogValue) = @_;
    return $self->SUPER::rightTrigger(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::rightTrigger');
}


# throws Exception
sub leftTrigger {
    my ($self, $layerManager, $gameKeyEvent, $xAnalogValue) = @_;
    return $self->SUPER::leftTrigger(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::leftTrigger');
}


sub onDestroyed {
    my ($self, $destroyedEvent) = @_;
    return $self->SUPER::onDestroyed(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::combat::destroy::event::DestroyedEvent'))) && __PACKAGE__->can('SUPER::onDestroyed');
}


sub getPickupBehavior {
    my ($self) = @_;
    return $self->SUPER::getPickupBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPickupBehavior');
        return $self->{pickupBehavior};
}


sub setPickupBehavior {
    my ($self, $pickupBehavior) = @_;
    return $self->SUPER::setPickupBehavior(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::pickup::PickupBehavior'))) && __PACKAGE__->can('SUPER::setPickupBehavior');
        $self->{pickupBehavior} = $pickupBehavior;
}


# throws Exception
sub addPart {
    my ($self, $pickedUpLayerInterfaceFactoryInterface) = @_;
    return $self->SUPER::addPart(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface'))) && __PACKAGE__->can('SUPER::addPart');
}


sub setPartInterfaceArray {
    my ($self, $partInterfaceArray) = @_;
    return $self->SUPER::setPartInterfaceArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPartInterfaceArray');
        $self->{partInterfaceArrayP} = $partInterfaceArray;
}


sub getPartInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getPartInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPartInterfaceArray');
        return $self->{partInterfaceArrayP};
}


sub toStringAppend {
    my ($self, $stringBuffer) = @_;
    return $self->SUPER::toStringAppend(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::toStringAppend');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $positionStrings = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
        $self->SUPER::toStringAppend($stringBuffer);
        $stringBuffer->append($commonSeps->{NEW_LINE});
        my $groupInterfaceArray = $self->getGroupInterface();
        my $size = scalar(@{$groupInterfaceArray});
        for (my $index = 0; $index < $size; $index++) {
            $stringBuffer->append(java::lang::Object::jstring($groupInterfaceArray->[$index]));
            $stringBuffer->append($commonSeps->{COMMA});
        }
        my $pickupBehavior = $self->getPickupBehavior();
        if (defined($pickupBehavior)) {
            $stringBuffer->append($commonSeps->{NEW_LINE});
            $stringBuffer->append(java::lang::Object::jstring($pickupBehavior));
        }
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer::READYFOREXPLOSION);
        $stringBuffer->appendboolean($self->{readyForExplosion});
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($self->{commonStrings}->{INIT});
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($positionStrings->{X_LABEL});
        $stringBuffer->appendint($self->{initX});
        $stringBuffer->append($positionStrings->{Y_LABEL});
        $stringBuffer->appendint($self->{initX});
        $stringBuffer->append($positionStrings->{Z_LABEL});
        $stringBuffer->appendint($self->{initZ});
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->toStringAppend($stringBuffer);
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory ();
use org::allbinary::game::combat::damage::DamageableInterface ();
use org::allbinary::game::combat::destroy::DestroyableInterface ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyedEvent ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::pickup::PickupBehavior ();
use org::allbinary::game::layer::pickup::PickupCompositeInterface ();
# lazy: use org::allbinary::game::part::PartInterface ();
# lazy: use org::allbinary::game::part::PartInterfaceUtil ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::layer::special::SpecialGameInputInterface ();

1;

