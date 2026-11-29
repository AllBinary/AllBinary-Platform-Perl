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

# Java interface
package org::allbinary::logic::visual::transform::BasicTransformerInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface';



sub setInputStream {
    my ($self, $inputStream) = @_;
    return $self->SUPER::setInputStream(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setInputStream');
    die "abstract method setInputStream";
}


sub setURIResolver {
    my ($self, $uriResolver) = @_;
    return $self->SUPER::setURIResolver(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setURIResolver');
    die "abstract method setURIResolver";
}


sub getStreamSource {
    my ($self) = @_;
    return $self->SUPER::getStreamSource(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStreamSource');
    die "abstract method getStreamSource";
}


sub getInputStream {
    my ($self) = @_;
    return $self->SUPER::getInputStream(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputStream');
    die "abstract method getInputStream";
}


sub getURIResolver {
    my ($self) = @_;
    return $self->SUPER::getURIResolver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getURIResolver');
    die "abstract method getURIResolver";
}


# throws Exception
sub translate {
    my ($self, $xmlDocumentStr) = @_;
    return $self->SUPER::translate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::translate');
    die "abstract method translate";
}

use java::io::InputStream ();
# use javax::xml::transform::URIResolver ();
# use javax::xml::transform::stream::StreamSource ();
use org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface ();

1;

