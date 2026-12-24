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

package org::allbinary::input::motion::button::TouchButtonsPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable';


sub _init_fields {
    my ($self) = @_;
    $self->{foregroundBasicColor} = undef unless exists $self->{foregroundBasicColor};
    $self->{foregroundColor} = 0 unless exists $self->{foregroundColor};
    $self->{basicSetColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))->getInstance();
    $self->{touchButtonFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonFactory'))->getInstance();
}


sub new {
    my ($class, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'foregroundColor'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{foregroundBasicColor} = $basicColor;
        $self->{foregroundColor} = int($basicColor // java::lang::Object::jnpe());
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        my $list = $self->{touchButtonFactory}->getList();
        $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->{foregroundBasicColor}, $self->{foregroundColor});
        my $touchButton = undef;
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $touchButton = $list->{objectArray}->[$index];
            $touchButton->paint($graphics);
        }
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $touchButton = $list->{objectArray}->[$index];
            $touchButton->paintHint($graphics);
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::input::motion::button::TouchButtonFactory ();

1;

