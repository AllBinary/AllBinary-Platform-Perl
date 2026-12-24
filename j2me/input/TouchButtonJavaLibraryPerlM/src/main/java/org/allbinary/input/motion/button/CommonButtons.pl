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

package org::allbinary::input::motion::button::CommonButtons;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::button::CommonButtons'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{STANDARD_BUTTON_SIZE} = 0 unless exists $self->{STANDARD_BUTTON_SIZE};
    $self->{NORMAL_BUTTON} = undef unless exists $self->{NORMAL_BUTTON};
    $self->{LARGE_BUTTON} = undef unless exists $self->{LARGE_BUTTON};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::motion::button::CommonButtons::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $commonButtonSize = 128;
        while ($commonButtonSize > 64) {
            my $totalColumns = ((((int($displayInfo->getLastWidth() / $commonButtonSize)) & 4294967295) ^ 2147483648) - 2147483648);
            my $totalRows = ((((int($displayInfo->getLastHeight() / $commonButtonSize)) & 4294967295) ^ 2147483648) - 2147483648);
            my $max = $totalColumns;
            if ($totalRows > $max) {
                $max = $totalRows;
            }
            if ($max > 9) {
                last;
            }
            $commonButtonSize = do { use integer; $commonButtonSize >> 1 };
        }
        $self->{STANDARD_BUTTON_SIZE} = $commonButtonSize;
        $self->{NORMAL_BUTTON} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, $self->{STANDARD_BUTTON_SIZE}, $self->{STANDARD_BUTTON_SIZE});
        $self->{LARGE_BUTTON} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, (((($self->{STANDARD_BUTTON_SIZE} << 1) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{STANDARD_BUTTON_SIZE} << 1) & 4294967295) ^ 2147483648) - 2147483648));
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();

1;

