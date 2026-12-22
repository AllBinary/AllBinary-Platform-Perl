# Generated Code Do Not Modify

package org::allbinary::graphics::opengles::RenderQualityStrings;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $INSTANCE, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::RenderQualityStrings'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{JOGL} = "JOGL";
    $self->{DETAIL} = "detail";
    $self->{CAMERA_BACK} = "cameraBack";
    $self->{CAR_GLOW} = "carGlow";
    $self->{SAMPLER} = "myTexture";
    $self->{LIGHT_POSITION} = "lightPos";
    $self->{LIGHT_COLOR} = "lightColor";
    $self->{CAMERA_POSITION} = "cameraPos";
    $self->{DIMENSION_SEPARATOR} = "x";
    $self->{BEGIN_METHOD} = "begin";
    $self->{LINKED_PROGRAM} = " linked=true program=";
    $self->{SHADER_LABEL} = " shader=";
    $self->{CREATE_METHOD} = "create";
    $self->{LINK_FAILURE} = "Failed to link ";
    $self->{ES3_REQUIRED} = "Expected an ES 3 context, got major version ";
    $self->{LEGACY_CACHED} = " quality=Legacy cached=true";
    $self->{AUTOMATIC_METHOD} = "automatic";
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::RenderQualityStrings::INSTANCE;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

