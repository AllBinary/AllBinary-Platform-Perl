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

package org::allbinary::game::ag::layer::pickup::points::PointsLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::AllBinaryLayer';


sub _init_fields {
    my ($self) = @_;
    $self->{points} = undef unless exists $self->{points};
}


sub new {
    my ($class, $points) = @_;
    my $self = $class->SUPER::new('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, 'org::allbinary::graphics::Rectangle'->new('org::allbinary::graphics::PointFactory'->getInstance()->{ZERO_ZERO}, 0, 0), 'org::allbinary::view::ViewPosition'->getInstanceD());
    _init_fields($self);
        # super(...) made $self above
        $self->{points} = $points;
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub visit {
    my ($self, $scoreableInterface) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::score::ScoreableInterface'))) && __PACKAGE__->can('SUPER::visit');
        $scoreableInterface->addPoints($self->{points});
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::score::ScoreableInterface ();
use org::allbinary::graphics::PointFactory ();
use org::allbinary::graphics::Rectangle ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::view::ViewPosition ();

1;

