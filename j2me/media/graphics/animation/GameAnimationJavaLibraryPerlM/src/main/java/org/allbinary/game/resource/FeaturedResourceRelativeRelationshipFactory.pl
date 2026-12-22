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

package org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::resource::FeaturedResourceFactory';

tie our $INSTANCE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory::INSTANCE;
}


# throws Exception
sub getRelativeRelationshipList {
    my ($self, $resource, $layer) = @_;
    return $self->SUPER::getRelativeRelationshipList(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getRelativeRelationshipList');
        my $featureReleaseList = $self->getList();
        my $size = $self->getList()->size();
        for (my $index = 0; $index < $size; $index++) {
            my $featureInterface = $featureReleaseList->{objectArray}->[$index];
            if ($featureInterface->isFeature()) {
                my $list = $featureInterface->getResourceRelativeRelationshipList($resource);
                if (!java::lang::Object::jsame($list, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
                    return $self->duplicate($list, $layer);
                }
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Not available for current feature selection or Resource: ")->append($resource)));
}


# throws Exception
sub duplicate {
    my ($self, $list, $layer) = @_;
    return $self->SUPER::duplicate(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::duplicate');
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
        my $newList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $relativeRelationship = $list->{objectArray}->[$index];
            $newList->add(($java::lang::Object::jloaded{'org::allbinary::layer::relationship::RelativeLayerRelationship'} // java::lang::Object::jload('org::allbinary::layer::relationship::RelativeLayerRelationship'))->new($layer, $pointFactory->createXY($relativeRelationship->getX(), $relativeRelationship->getY()), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance()));
        }
        return $newList;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::RelativeRelationship ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::relationship::RelativeLayerRelationship ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::resource::FeaturedResourceFactory ();

1;

