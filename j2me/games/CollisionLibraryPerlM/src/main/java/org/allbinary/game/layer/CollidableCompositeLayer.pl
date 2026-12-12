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

package org::allbinary::game::layer::CollidableCompositeLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AllBinaryGameLayer','org::allbinary::game::collision::CollidableInterfaceCompositeInterface';

tie our $NULL_COLLIDABLE_COMPOSITE_LAYER, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{collidableInferface} = ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'))->getInstance()->createBehavior();
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::layer::CollidableCompositeLayer::NULL_COLLIDABLE_COMPOSITE_LAYER, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::CollidableCompositeLayer::NULL_COLLIDABLE_COMPOSITE_LAYER = 'org::allbinary::game::layer::CollidableCompositeLayer'->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')), ($org::allbinary::view::ViewPositionBase::NULL_VIEW_POSITION // java::lang::Object::jstatic('org::allbinary::view::ViewPositionBase', 'NULL_VIEW_POSITION')), ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'))->getInstance());
        }
        return $org::allbinary::game::layer::CollidableCompositeLayer::NULL_COLLIDABLE_COMPOSITE_LAYER;
}


sub new {
    my ($class, $name, $layerInfo, $viewPosition, $collidableBaseBehaviorFactory) = @_;
    my $self = $class->SUPER::new($name, $layerInfo, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        if (!java::lang::Object::jsame($collidableBaseBehaviorFactory, ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'))->getInstance())
            ) {
            $self->setCollidableInferface($collidableBaseBehaviorFactory->createBehavior());
        }
    return $self;
}


sub getArtificialIntelligenceInterface {
    my ($self) = @_;
    return $self->SUPER::getArtificialIntelligenceInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getArtificialIntelligenceInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{commonStrings}->{NOT_IMPLEMENTED}, $self);
        return ($java::lang::Object::jloaded{'org::allbinary::ai::ArtificialIntelligence'} // java::lang::Object::jload('org::allbinary::ai::ArtificialIntelligence'))->getInstance();
}


sub getCollidableInferface {
    my ($self) = @_;
    return $self->SUPER::getCollidableInferface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCollidableInferface');
        return $self->{collidableInferface};
}


sub setCollidableInferface {
    my ($self, $collidableInferface) = @_;
    return $self->SUPER::setCollidableInferface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::collision::CollidableBaseBehavior'))) && __PACKAGE__->can('SUPER::setCollidableInferface');
        $self->{collidableInferface} = $collidableInferface;
}


sub implmentsCollidableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsCollidableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsCollidableInterface');
        return 1;
}


sub toStringAppend {
    my ($self, $stringBuffer) = @_;
    return $self->SUPER::toStringAppend(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::toStringAppend');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $self->SUPER::toStringAppend($stringBuffer);
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append(java::lang::Object::jstring($self->getCollidableInferface()));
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
# lazy: use org::allbinary::ai::ArtificialIntelligence ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::game::collision::CollidableBaseBehavior ();
# lazy: use org::allbinary::game::collision::CollidableBaseBehaviorFactory ();
use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::logic::NullUtil ();
use org::allbinary::game::layer::AllBinaryGameLayer ();

1;

