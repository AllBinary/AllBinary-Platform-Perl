# Generated Code Do Not Modify

# No demo is active unless the game supplies one. 
package org::allbinary::graphics::opengles::BaseRenderQualitySource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::graphics::opengles::RenderQualitySource';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub scene {
    my ($self) = @_;
        return ($org::allbinary::graphics::opengles::FrameQuality::NONE // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'NONE'));
}


sub targetMs {
    my ($self) = @_;
        return 33;
}

use java::lang::Object ();
use org::allbinary::graphics::opengles::RenderQualitySource ();
use org::allbinary::graphics::opengles::FrameQuality ();

1;

