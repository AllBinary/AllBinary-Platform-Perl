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

package org::allbinary::game::layer::SpriteFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::layer::SpriteFactoryInterface';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::SpriteFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::SpriteFactory::instance;
}


sub createSprite {
    my ($self, $image, $frameWidth, $frameHeight) = @_;
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::game::Sprite'} // java::lang::Object::jload('javax::microedition::lcdui::game::Sprite'))->new($image, $frameWidth, $frameHeight, ((((int($image->getWidth() / $frameWidth)) & 4294967295) ^ 2147483648) - 2147483648), ((((int($image->getHeight() / $frameHeight)) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::game::layer::SpriteFactoryInterface ();

1;

