# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

package org::allbinary::game::layer::geological::resources::GeologicalGameResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::resources::BasicGameResources';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::layer::geological::resources::GeologicalGameResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::geological::resources::GeologicalGameResources::instance = 'org::allbinary::game::layer::geological::resources::GeologicalGameResources'->new();
        }
        return $org::allbinary::game::layer::geological::resources::GeologicalGameResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
        my $ROOT = "/resource";
        my $SMALL = "_20_by_20.png";
        my $MEDIUM = $SMALL;
        my $SIZE_FOUR = $SMALL;
        my $SIZE_FIVE = $SMALL;
        my $SIZE_SIX = $SMALL;
        my $SIZE = [$SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX];
        $self->SUPER::init($ROOT, $SIZE);
    return $self;
}


# throws Exception
sub append {
    my ($self, $ROOT, $sizeString) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::append');
        $self->SUPER::append($ROOT, $sizeString);
}


# throws Exception
sub getString {
    my ($self) = @_;
    return $self->SUPER::getString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getString');
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::layer::resources::GameGraphicsResourceUtil'} // java::lang::Object::jload('org::allbinary::game::layer::resources::GameGraphicsResourceUtil'))->getInstance()->getStringForFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance()->{SPRITE_QUARTER_ROTATION_GRAPHICS});
        } else {
            return $self->SUPER::getString();
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layer::resources::BasicGameResources ();
# lazy: use org::allbinary::game::layer::resources::GameGraphicsResourceUtil ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

