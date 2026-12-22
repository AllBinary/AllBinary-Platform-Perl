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

package org::allbinary::game::layer::hud::basic::ImageHealthGraphic;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::hud::basic::HealthGraphic';


sub _init_fields {
    my ($self) = @_;
    $self->{image} = undef unless exists $self->{image};
}


sub new {
    my ($class, $animationInterface, $healthInterface, $location, $direction) = @_;
    my $self = $class->SUPER::new($animationInterface, $healthInterface, $location, $direction);
    _init_fields($self);
        # super(...) made $self above
        $self->{image} = [(undef) x ($self->{healthInterface}->getMaxHealth())];
        my $imageCacheFactory = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance();
        for (my $numOfHealth = 0; $numOfHealth <= $self->{max}; $numOfHealth++) {
            do { my $ja = $self->{image}; my $ji = $numOfHealth; $ja->[$ji] = $imageCacheFactory->get($self, (((($numOfHealth + ((((1 * 10) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), 10) };
        }
        for (my $numOfHealth = 0; $numOfHealth <= $self->{max}; $numOfHealth++) {
            for (my $index = 0; $index < $numOfHealth; $index++) {
                $self->{animationInterface}->paint($self->{image}->[$numOfHealth]->getGraphics(), (((($numOfHealth * 10) & 4294967295) ^ 2147483648) - 2147483648), 0);
            }
        }
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->drawImage($self->{image}->[$self->{max}], $self->{x}, $self->{y}, ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT')));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationInterface ();
# lazy: use org::allbinary::game::health::HealthInterface ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::image::ImageCacheFactory ();

1;

