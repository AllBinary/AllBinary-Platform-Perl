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

package org::allbinary::game::ag::ai::scroller::FlockingAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';


sub _init_fields {
    my ($self) = @_;
    $self->{allowedDistance} = 0 unless exists $self->{allowedDistance};
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'allowedDistance'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        my $allowedDistance = $hashtable->get(($org::allbinary::game::ag::ai::scroller::BasePatrolAI::MAX_DISTANCE // java::lang::Object::jstatic('org::allbinary::game::ag::ai::scroller::BasePatrolAI', 'MAX_DISTANCE')));
        $self->{allowedDistance} = int($allowedDistance // java::lang::Object::jnpe());
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        my $maxDistance = 0;
        my $farAllbinaryLayer = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
        my $groupLayerManagerListener = ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))->getInstance();
        my $list = $groupLayerManagerListener->getList(($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance()->{ENEMY});
        my $size = $list->size();
        my $allBinaryLayer = undef;
        my $ownerLayerInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $allBinaryLayer = $list->get($index);
            if ($allBinaryLayer->getType() != ($java::lang::Object::jloaded{'org::allbinary::game::layer::weapon::WeaponLayer'} // java::lang::Object::jload('org::allbinary::game::layer::weapon::WeaponLayer'))->getStaticType()) {
                my $distance = $self->getXYDistance($allBinaryLayer);
                if ($distance > $maxDistance) {
                    $maxDistance = $distance;
                    $farAllbinaryLayer = $allBinaryLayer;
                    if ($distance > $self->{allowedDistance}) {
                        last;
                    }
                }
            }
        }
        if ($maxDistance > $self->{allowedDistance}) {
            if (!java::lang::Object::jsame($farAllbinaryLayer, ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER')))
            ) {
                $ownerLayerInterface = $self->getOwnerLayerInterface();
                if ($farAllbinaryLayer->getXP() < $ownerLayerInterface->getXP()) {
                    $self->processKeyAI(($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')));
                } elsif ($farAllbinaryLayer->getXP() > $ownerLayerInterface->getXP()) {
                    $self->processKeyAI(($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')));
                } elsif ($farAllbinaryLayer->getYP() > $ownerLayerInterface->getYP()) {
                    $self->processKeyAI(($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')));
                } elsif ($farAllbinaryLayer->getYP() < $ownerLayerInterface->getYP()) {
                    $self->processKeyAI(($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')));
                }
            }
        }
}


sub getXYDistance {
    my ($self, $allBinaryLayer) = @_;
    return $self->SUPER::getXYDistance(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getXYDistance');
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $xTotalDistance = ((((($allBinaryLayer->getXP() + $allBinaryLayer->getHalfWidth()) - ($ownerLayerInterface->getXP() + $ownerLayerInterface->getHalfWidth())) & 4294967295) ^ 2147483648) - 2147483648);
        my $yTotalDistance = ((((($allBinaryLayer->getYP() + $allBinaryLayer->getHalfHeight()) - ($ownerLayerInterface->getYP() + $ownerLayerInterface->getHalfHeight())) & 4294967295) ^ 2147483648) - 2147483648);
        my $mathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
        my $totalDistance = (((($mathUtil->abs($xTotalDistance) + $mathUtil->abs($yTotalDistance)) & 4294967295) ^ 2147483648) - 2147483648);
        return $totalDistance;
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayer ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::ag::ai::scroller::BasePatrolAI ();

1;

