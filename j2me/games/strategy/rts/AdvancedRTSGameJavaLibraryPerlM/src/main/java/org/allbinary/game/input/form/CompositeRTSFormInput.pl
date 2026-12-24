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

package org::allbinary::game::input::form::CompositeRTSFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::form::RTSFormInput';


sub _init_fields {
    my ($self) = @_;
    $self->{rtsFormInputArray} = undef unless exists $self->{rtsFormInputArray};
    $self->{itemIndex} = undef unless exists $self->{itemIndex};
    $self->{isPrimaryWaypointCreator} = 0 unless exists $self->{isPrimaryWaypointCreator};
}


sub new {
    my ($class, $groupInterface, $isPrimaryWaypointCreator, $itemIndex) = @_;
    @{$java::lang::Object::jpre{$class}}{'isPrimaryWaypointCreator'} = (0); my $self = $class->SUPER::new($groupInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{itemIndex} = $itemIndex;
        $self->{isPrimaryWaypointCreator} = $isPrimaryWaypointCreator;
        $self->{rtsFormInputArray} = [(undef) x (2)];
        do { my $ja = $self->{rtsFormInputArray}; my $ji = 0; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::form::WaypointRTSFormInput'} // java::lang::Object::jload('org::allbinary::game::input::form::WaypointRTSFormInput'))->new($self->{groupInterfaceArray}, $isPrimaryWaypointCreator) };
        do { my $ja = $self->{rtsFormInputArray}; my $ji = 1; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::form::UnitRTSFormInput'} // java::lang::Object::jload('org::allbinary::game::input::form::UnitRTSFormInput'))->new($self->{groupInterfaceArray}) };
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $size = scalar(@{$self->{rtsFormInputArray}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{rtsFormInputArray}->[$index]->setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        }
}


# throws Exception
sub processAtPoint {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) = @_;
    return $self->SUPER::processAtPoint(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::processAtPoint');
        my $scrollSelectionForm = $rtsPlayerLayerInterface->getCurrentScrollSelectionForm();
        my $index = $scrollSelectionForm->getSelectedIndexForPoint($point);
        if ($self->isStickyItemSelected() && java::lang::Object::jsame($associatedRtsLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            if ($self->getSelectedStickyItemIndex() <= $self->{itemIndex}->[0]) {
                $self->{rtsFormInputArray}->[0]->processAtPoint($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
            }
        } elsif ($index > $self->{itemIndex}->[0]) {
            $self->{rtsFormInputArray}->[1]->processAtPoint($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
        }
}


# throws Exception
sub processGameSpecific {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) = @_;
    return $self->SUPER::processGameSpecific(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::processGameSpecific');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{INDEX_LABEL} // 'null') . $index . " > " . $self->{itemIndex}->[0], $self, $commonStrings->{PROCESS});
        if ($self->isStickyItemSelected() && java::lang::Object::jsame($associatedRtsLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            if ($self->getSelectedStickyItemIndex() <= $self->{itemIndex}->[0]) {
                $self->{rtsFormInputArray}->[0]->processGameSpecific($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
            }
        } elsif ($index > $self->{itemIndex}->[0]) {
            $self->{rtsFormInputArray}->[1]->processGameSpecific($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
        }
}


# throws Exception
sub processSticky {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) = @_;
    return $self->SUPER::processSticky(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::processSticky');
        return $self->{rtsFormInputArray}->[0]->processSticky($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
}


# throws Exception
sub processStickyGameSpecific {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) = @_;
    return $self->SUPER::processStickyGameSpecific(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::processStickyGameSpecific');
        $self->{rtsFormInputArray}->[0]->processStickyGameSpecific($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
}


sub getSelectedStickyItemIndex {
    my ($self) = @_;
    return $self->SUPER::getSelectedStickyItemIndex(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedStickyItemIndex');
        return (((($self->{rtsFormInputArray}->[0]->getSelectedStickyItemIndex()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub isStickyItemSelected {
    my ($self) = @_;
    return $self->SUPER::isStickyItemSelected(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isStickyItemSelected');
        return $self->{rtsFormInputArray}->[0]->isStickyItemSelected();
}


sub setStickyItemSelected {
    my ($self, $stickyItemSelected) = @_;
    return $self->SUPER::setStickyItemSelected(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStickyItemSelected');
        $self->{rtsFormInputArray}->[0]->setStickyItemSelected($stickyItemSelected);
}


sub getSelectedStickyItem {
    my ($self) = @_;
    return $self->SUPER::getSelectedStickyItem(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedStickyItem');
        return $self->{rtsFormInputArray}->[0]->getSelectedStickyItem();
}


sub setSelectedStickyItem {
    my ($self, $selectedStickyItem) = @_;
    return $self->SUPER::setSelectedStickyItem(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::setSelectedStickyItem');
        $self->{rtsFormInputArray}->[0]->setSelectedStickyItem($selectedStickyItem);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::string::CommonLabels ();
use org::allbinary::game::input::form::RTSFormInput ();
# lazy: use org::allbinary::game::input::form::WaypointRTSFormInput ();
# lazy: use org::allbinary::game::input::form::UnitRTSFormInput ();

1;

