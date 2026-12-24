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

package org::allbinary::game::displayable::canvas::MyFormUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::displayable::canvas::MyFormUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{popupMenuRectangle} = ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON'));
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::displayable::canvas::MyFormUtil::instance;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
        my $font = $graphics->getFont();
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $isOpenGL = $features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL});
        my $TOTAL_CHAR_WIDTH = (($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance()->isJOGL() && $isOpenGL ? 2 : 3);
        my $width = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, $TOTAL_CHAR_WIDTH);
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
        if ($displayInfo->getLastHeight() < 320) {
            $self->{popupMenuRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new($pointFactory->createXY(0, 25), $width, ((((((((($font->getHeight() * 4) & 4294967295) ^ 2147483648) - 2147483648)) + 2) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            $self->{popupMenuRectangle} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new($pointFactory->createXY(0, (((($displayInfo->getLastHalfHeight() - 70) & 4294967295) ^ 2147483648) - 2147483648)), $width, ((((($font->getHeight() * 5) & 4294967295) ^ 2147483648) - 2147483648)));
        }
}


sub getPopupMenuRectangle {
    my ($self) = @_;
        return $self->{popupMenuRectangle};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::threed::SWTJOGLProcessor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

