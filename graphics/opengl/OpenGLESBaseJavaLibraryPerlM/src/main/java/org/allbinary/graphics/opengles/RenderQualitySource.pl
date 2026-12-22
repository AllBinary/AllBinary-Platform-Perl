# Generated Code Do Not Modify

# Game state and frame budget used by adaptive rendering. 
# Java interface
package org::allbinary::graphics::opengles::RenderQualitySource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub scene {
    my ($self) = @_;
    die "abstract method scene";
}


sub targetMs {
    my ($self) = @_;
    die "abstract method targetMs";
}


1;

