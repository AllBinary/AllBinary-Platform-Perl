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

package org::allbinary::game::paint::ColorFillPaintableFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::paint::ColorFillPaintableFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::game::paint::ColorFillPaintableFactory::instance;
}


sub getInstance_j2 {
    my ($self, $basicColor, $forThreedCanvas) = @_;
        my $operatingSystem = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
        if ($operatingSystem->isOverScan()) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::paint::OverScanColorFillPaintable'} // java::lang::Object::jload('org::allbinary::game::paint::OverScanColorFillPaintable'))->new($basicColor);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::game::paint::ColorFillPaintable'} // java::lang::Object::jload('org::allbinary::game::paint::ColorFillPaintable'))->new($basicColor);
        }
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::game::paint::ColorFillPaintable ();
# lazy: use org::allbinary::game::paint::OverScanColorFillPaintable ();

1;

