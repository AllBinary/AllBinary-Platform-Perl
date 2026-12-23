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

package org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::resource::FeaturedResourceFactory';

tie our $INSTANCE, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'->new() };


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory::INSTANCE;
}


# throws Exception
sub getRectangle {
    my ($self, $resource) = @_;
    return $self->SUPER::getRectangle(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getRectangle');
        return $self->getRectangleXY($resource, 0, 0);
}


# throws Exception
sub getRectangleXY {
    my ($self, $resource, $x, $y) = @_;
    return $self->SUPER::getRectangleXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::getRectangleXY');
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
        my $list = $self->getList();
        my $scale = int(($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->{SCALE}->getValue() // java::lang::Object::jnpe());
        my $size = $self->getList()->size();
        for (my $index = 0; $index < $size; $index++) {
            my $featureInterface = $list->{objectArray}->[$index];
            if ($featureInterface->isFeature()) {
                my $rectangle = $featureInterface->getRectangle($resource);
                if (!java::lang::Object::jsame($rectangle, ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')))
            ) {
                    return ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new($pointFactory->createXY($x, $y), (do { use integer; ((((($rectangle->getWidth() * $scale) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 }), (do { use integer; ((((($rectangle->getHeight() * $scale) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 }));
                }
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("No rectangle available for current feature selection or Resource: ")->append($resource)));
}


# throws Exception
sub getProcedural {
    my ($self, $resource) = @_;
    return $self->SUPER::getProcedural(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getProcedural');
        return $self->getBasicAnimationInterfaceFactoryInstance($resource);
}


# throws Exception
sub get {
    my ($self, $resource) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        return $self->getBasicAnimationInterfaceFactoryInstance($resource);
}


# throws Exception
sub getBasicAnimationInterfaceFactoryInstance {
    my ($self, $resource) = @_;
    return $self->SUPER::getBasicAnimationInterfaceFactoryInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getBasicAnimationInterfaceFactoryInstance');
        my $list = $self->getList();
        my $resourceTypeAvailableList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $self->getList()->size();
        my $featureInterface = undef;
        my $animationInterfaceFactoryInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $featureInterface = $list->{objectArray}->[$index];
            if ($featureInterface->isFeature()) {
                $resourceTypeAvailableList->add($featureInterface);
                $animationInterfaceFactoryInterface = $featureInterface->getBasicAnimationInterfaceFactoryInstance($resource);
                if (!java::lang::Object::jsame($animationInterfaceFactoryInterface, ($org::allbinary::animation::NullAnimationFactory::NULL_NOT_FOR_USE_ANIMATION_FACTORY // java::lang::Object::jstatic('org::allbinary::animation::NullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY')))
            ) {
                    return $animationInterfaceFactoryInterface;
                }
            }
        }
        if ($resourceTypeAvailableList->size() > 0) {
            my $NO_ANIMATION_AVAILABLE_FROM = "No animation available from: ";
            my $FOR_FACTORIES = " factories: ";
            my $FOR_RESOURCE = " for Resource: ";
            my $HAS_KEY = " has: ";
            my $RESOURCES_LABEL = " resources ";
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($NO_ANIMATION_AVAILABLE_FROM);
            $stringBuffer->appendint($resourceTypeAvailableList->size());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{FORWARD_SLASH});
            $stringBuffer->appendint($size);
            $stringBuffer->append($FOR_FACTORIES);
            my $size2 = $resourceTypeAvailableList->size();
            for (my $index = 0; $index < $size2; $index++) {
                $stringBuffer->append(java::lang::Object::jstring($resourceTypeAvailableList->get($index)));
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA_SEP});
            }
            $stringBuffer->append($FOR_RESOURCE);
            $stringBuffer->append($resource);
            for (my $index = 0; $index < $size; $index++) {
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
                $featureInterface = $list->{objectArray}->[$index];
                if ($featureInterface->isFeature()) {
                    $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($featureInterface));
                    $stringBuffer->append($HAS_KEY);
                    $stringBuffer->appendint($featureInterface->getHashtable()->size());
                    $stringBuffer->append($RESOURCES_LABEL);
                }
            }
            die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring($stringBuffer));
        } else {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            for (my $index = 0; $index < $size; $index++) {
                $featureInterface = $list->{objectArray}->[$index];
                $stringBuffer->append(java::lang::Object::jstring($featureInterface));
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
            }
            my $result = java::lang::Object::jstring($stringBuffer);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring($stringBuffer->append("No feature resource type available for Resource: ")->append($resource)->append(" Resource Factories Available: ")->append($result)));
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
use org::allbinary::game::resource::FeaturedResourceFactory ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::animation::NullAnimationFactory ();

1;

