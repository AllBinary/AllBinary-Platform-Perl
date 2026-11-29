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
package org::allbinary::media::image::search::ImageComparisonSearchResultsListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::BasicEventListenerInterface';



sub onImageComparisonResultsEvent {
    my ($self, $imageComparisonSearchResultsEvent) = @_;
    return $self->SUPER::onImageComparisonResultsEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onImageComparisonResultsEvent');
    die "abstract method onImageComparisonResultsEvent";
}

use org::allbinary::logic::util::event::BasicEventListenerInterface ();

1;

