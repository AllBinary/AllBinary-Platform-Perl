# Generated Code Do Not Modify

package AppTest;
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


sub testAddition {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals(2, ((((1 + 1) & 4294967295) ^ 2147483648) - 2147483648));
}


sub testStringEquality {
    my ($self) = @_;
        my $expected = "Hello World!";
        my $actual = "Hello World!";
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertEquals($expected, $actual);
}


sub testBooleanAssertions {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertTrue(1);
        ($java::lang::Object::jloaded{'org::junit::jupiter::api::Assertions'} // java::lang::Object::jload('org::junit::jupiter::api::Assertions'))->assertFalse(0);
}

use java::lang::Object ();
# lazy: use org::junit::jupiter::api::Assertions ();
# lazy: use org::junit::jupiter::api::DisplayName ();
# lazy: use org::junit::jupiter::api::Test ();

1;

