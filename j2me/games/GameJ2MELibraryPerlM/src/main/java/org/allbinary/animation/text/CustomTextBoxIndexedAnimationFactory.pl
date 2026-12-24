# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::animation::text::CustomTextBoxIndexedAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{scaleProperties} = undef unless exists $self->{scaleProperties};
    $self->{maxLength} = 0 unless exists $self->{maxLength};
}


sub new {
    my ($class, $fontSize, $maxLength) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{scaleProperties} = ($java::lang::Object::jloaded{'org::allbinary::media::ScaleProperties'} // java::lang::Object::jload('org::allbinary::media::ScaleProperties'))->new();
        $self->{scaleProperties}->{scaleHeight} = $fontSize;
        $self->{maxLength} = $maxLength;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance();
        my $abCanvas = $abToGBUtil->{abCanvas};
        my $font = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), $self->{scaleProperties}->{scaleHeight});
        my $customTextBox = ($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextBox2'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextBox2'))->new($abCanvas->getCustomCommandListener(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, $self->{maxLength}, ($javax::microedition::lcdui::TextField::ANY // java::lang::Object::jstatic('javax::microedition::lcdui::TextField', 'ANY')), $font, $abCanvas->getLayerManager()->getBackgroundBasicColor(), $abCanvas->getLayerManager()->getForegroundBasicColor());
        return ($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextBoxIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextBoxIndexedAnimation'))->new($customTextBox);
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
        my $fontSize = $self->{scaleProperties}->{scaleHeight};
        $self->{scaleProperties} = $scaleProperties;
        if ($self->{scaleProperties}->{scaleHeight} < 6) {
            $self->{scaleProperties}->{scaleHeight} = $fontSize;
        }
}

use java::lang::Object ();
use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::TextField ();
# lazy: use org::allbinary::graphics::form::item::CustomTextBox ();
# lazy: use org::allbinary::animation::Animation ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::animation::text::CustomTextBox2 ();
# lazy: use org::allbinary::animation::text::CustomTextBoxIndexedAnimation ();

1;

