# Generated Code Do Not Modify

package org::allbinary::time::TimeTypeTest;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub millisForHourLocal {
    my ($class, $hour) = @_;
        my $cal = 'java::util::Calendar'->getInstance();
        $cal->set(($java::util::Calendar::HOUR_OF_DAY // java::lang::Object::jstatic('java::util::Calendar', 'HOUR_OF_DAY')), $hour);
        $cal->set(($java::util::Calendar::MINUTE // java::lang::Object::jstatic('java::util::Calendar', 'MINUTE')), 0);
        $cal->set(($java::util::Calendar::SECOND // java::lang::Object::jstatic('java::util::Calendar', 'SECOND')), 0);
        $cal->set(($java::util::Calendar::MILLISECOND // java::lang::Object::jstatic('java::util::Calendar', 'MILLISECOND')), 0);
        return $cal->getTimeInMillis();
}


sub isNight_returnsTrue_for_hours_less_than_6 {
    my ($self) = @_;
        for my $h (@{java::lang::Object::jforeach([0, 1, 2, 3, 4, 5])}) {
            my $util = 'org::allbinary::time::TestableTimeTypeUtil'->new($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertTrue($util->isNight(), "Expected night for hour=" . $h);
        }
}


sub isNight_returnsTrue_for_hours_greater_than_18 {
    my ($self) = @_;
        for my $h (@{java::lang::Object::jforeach([19, 20, 21, 22, 23])}) {
            my $util = 'org::allbinary::time::TestableTimeTypeUtil'->new($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertTrue($util->isNight(), "Expected night for hour=" . $h);
        }
}


sub isNight_returnsFalse_for_boundary_hours_6_and_18 {
    my ($self) = @_;
        for my $h (@{java::lang::Object::jforeach([6, 18])}) {
            my $util = 'org::allbinary::time::TestableTimeTypeUtil'->new($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertFalse($util->isNight(), "Expected day for boundary hour=" . $h);
        }
}


sub getNightOrDay_returns_expected_label {
    my ($self) = @_;
        my $nightUtil = 'org::allbinary::time::TestableTimeTypeUtil'->new(0);
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($nightUtil->{NIGHT}, $nightUtil->getNightOrDay());
        my $dayUtil = 'org::allbinary::time::TestableTimeTypeUtil'->new(12);
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($dayUtil->{DAY}, $dayUtil->getNightOrDay());
}


sub getHourOfDay_long_converts_epoch_to_local_hour {
    my ($self) = @_;
        my $util = 'org::allbinary::time::TimeTypeUtil'->new();
        for my $h (@{java::lang::Object::jforeach([0, 6, 12, 18, 23])}) {
            my $millis = 'org::allbinary::time::TimeTypeTest'->millisForHourLocal($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($h, $util->getHourOfDay($millis), "Hour mismatch for h=" . $h);
        }
}


sub isNight_long_expected_ranges {
    my ($self) = @_;
        my $util = 'org::allbinary::time::TimeTypeUtil'->new();
        for my $h (@{java::lang::Object::jforeach([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23])}) {
            my $millis = 'org::allbinary::time::TimeTypeTest'->millisForHourLocal($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertTrue($util->isNight($millis), "Expected night for hour=" . $h);
        }
        for my $h (@{java::lang::Object::jforeach([6, 7, 12, 18])}) {
            my $millis = 'org::allbinary::time::TimeTypeTest'->millisForHourLocal($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertFalse($util->isNight($millis), "Expected day for hour=" . $h);
        }
}


sub getNightOrDay_long_consistency {
    my ($self) = @_;
        my $util = 'org::allbinary::time::TimeTypeUtil'->new();
        my $nightMillis = 'org::allbinary::time::TimeTypeTest'->millisForHourLocal(0);
        my $dayMillis = 'org::allbinary::time::TimeTypeTest'->millisForHourLocal(12);
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($util->{NIGHT}, $util->getNightOrDay($nightMillis));
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($util->{DAY}, $util->getNightOrDay($dayMillis));
}


sub boundaries_day_for_long_based_api {
    my ($self) = @_;
        my $util = 'org::allbinary::time::TimeTypeUtil'->new();
        for my $h (@{java::lang::Object::jforeach([6, 18])}) {
            my $millis = 'org::allbinary::time::TimeTypeTest'->millisForHourLocal($h);
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertFalse($util->isNight($millis));
            ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($util->{DAY}, $util->getNightOrDay($millis));
        }
}


sub constants_accessible_and_stable {
    my ($self) = @_;
        my $util = 'org::allbinary::time::TimeTypeUtil'->new();
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals("Night", $util->{NIGHT});
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals("Day", $util->{DAY});
}


sub getInstance_returns_same_singleton {
    my ($self) = @_;
        my $a = java::lang::Object::jstatic('org::allbinary::time::TimeTypeTest', 'TimeTypeUtil')->getInstance();
        my $b = java::lang::Object::jstatic('org::allbinary::time::TimeTypeTest', 'TimeTypeUtil')->getInstance();
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertSame($a, $b);
}
{
    package org::allbinary::time::TestableTimeTypeUtil;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::time::TimeTypeUtil';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{hour} = 0 unless exists $self->{hour};
    }
    

    sub new {
        my ($class, $hour) = @_;
        @{$java::lang::Object::jpre{$class}}{'hour'} = (0); my $self = $class->SUPER::new();
        _init_fields($self);
            $self->{hour} = $hour;
        return $self;
    }
    

    sub getHourOfDay {
        my ($self) = @_;
        return $self->SUPER::getHourOfDay(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHourOfDay');
            return $self->{hour};
    }
    }


use java::lang::Object ();
use java::util::Calendar ();
# lazy: use org::junit::jupiter::api::Assertions ();
# lazy: use org::junit::jupiter::api::DisplayName ();
# lazy: use org::junit::jupiter::api::Test ();

1;

