# Generated Code Do Not Modify

#J2SEForJ2ME
package org::allbinary::game::displayable::canvas::NullDisplayable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Canvas';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::displayable::canvas::NullDisplayable'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{baseGameStatistics} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameStatisticsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameStatisticsFactory'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::displayable::canvas::NullDisplayable::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{baseGameStatistics}->nextRefresh();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::canvas::BaseGameStatistics ();
# lazy: use org::allbinary::canvas::GameStatisticsFactory ();

1;

