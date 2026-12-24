# Generated Code Do Not Modify

package org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub addCommands {
    my ($self, $anyType) = @_;
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance();
        my $canvas = $anyType;
        $canvas->addCommand($gameCommandsFactory->{QUIT_COMMAND});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();

1;

