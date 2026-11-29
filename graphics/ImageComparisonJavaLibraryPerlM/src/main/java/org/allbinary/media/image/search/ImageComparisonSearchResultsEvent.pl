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

package org::allbinary::media::image::search::ImageComparisonSearchResultsEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{imageComparisonSearch} = undef unless exists $self->{imageComparisonSearch};
}


sub new {
    my ($class, $anyType, $imageComparisonSearch) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
        $self->setImageComparisonSearch($imageComparisonSearch);
    return $self;
}


sub getImageComparisonSearch {
    my ($self) = @_;
    return $self->SUPER::getImageComparisonSearch(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImageComparisonSearch');
        return $self->{imageComparisonSearch};
}


sub setImageComparisonSearch {
    my ($self, $imageComparisonSearch) = @_;
    return $self->SUPER::setImageComparisonSearch(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageComparisonSearch');
        $self->{imageComparisonSearch} = $imageComparisonSearch;
}

use java::lang::Object ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

