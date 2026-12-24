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

package org::allbinary::game::configuration::feature::GraphicsFeatureFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING});
    $self->{TRANSPARENT_IMAGE_CREATION} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("Transparent Image Creation");
    $self->{IMAGE_GRAPHICS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("Image Graphics");
    $self->{IMAGE_ROTATION_ON_THE_FLY} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("Image Rotated On The Fly");
    $self->{IMAGE_TO_ARRAY_GRAPHICS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("Image To Array Graphics");
    $self->{SPRITE_QUARTER_ROTATION_GRAPHICS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("Sprite Quarter Rotation Graphics");
    $self->{SPRITE_FULL_GRAPHICS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("Sprite Full Rotation Graphics");
    $self->{VECTOR_GRAPHICS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("BasicArrayList Graphics");
    $self->{VECTOR_TO_IMAGE_GRAPHICS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeature'))->new("BasicArrayList To Image Graphics");
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::GraphicsFeatureFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeature ();

1;

