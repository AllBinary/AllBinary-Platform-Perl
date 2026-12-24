# Generated Code Do Not Modify

package org::allbinary::game::input::ActivityFractureControllerUtilFactory;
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


sub getInstance {
    my ($class) = @_;
        my $SDK_VERSION = ($java::lang::Object::jloaded{'org::allbinary::android::AndroidInfoFactory'} // java::lang::Object::jload('org::allbinary::android::AndroidInfoFactory'))->getInstance()->getVersion();
        if ($SDK_VERSION <= 8) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidAPI1KeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::AndroidAPI1KeyFactory'))->getInstance();
        } elsif ($SDK_VERSION <= 11) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidAPI9KeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::AndroidAPI9KeyFactory'))->getInstance();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidAPI12KeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::AndroidAPI12KeyFactory'))->getAPI12Instance();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::android::AndroidInfoFactory ();
# lazy: use org::allbinary::game::input::AndroidAPI12KeyFactory ();
# lazy: use org::allbinary::game::input::AndroidAPI9KeyFactory ();
# lazy: use org::allbinary::game::input::AndroidAPI1KeyFactory ();

1;

