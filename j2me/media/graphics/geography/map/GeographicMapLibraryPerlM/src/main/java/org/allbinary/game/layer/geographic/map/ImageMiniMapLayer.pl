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

package org::allbinary::game::layer::geographic::map::ImageMiniMapLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::geographic::map::MiniMapLayer';


sub _init_fields {
    my ($self) = @_;
    $self->{image} = ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $geographicMapInterface, $viewPosition) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor'} = (0); my $self = $class->SUPER::new($geographicMapInterface, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $aWidth = $self->{allBinaryTiledLayer}->getWidth();
        my $aHeight = $self->{allBinaryTiledLayer}->getHeight();
        $self->{image} = ($java::lang::Object::jloaded{'org::allbinary::image::PaintableToImageUtil'} // java::lang::Object::jload('org::allbinary::image::PaintableToImageUtil'))->getImage($self->{allBinaryTiledLayer}, $aWidth, $aHeight);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->drawImage($self->{image}, $self->{x}, $self->{y}, $self->{anchor});
        $self->paintDots($graphics);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::image::PaintableToImageUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::layer::geographic::map::MiniMapLayer ();

1;

