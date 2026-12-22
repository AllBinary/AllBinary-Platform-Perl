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

package org::allbinary::logic::visual::transform::StoreTransformer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::BasicTransformer';



sub new {
    my ($class, $abeClientInformation, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($abeClientInformation, $transformInfoInterface);
        # super(...) made $self above
        $self->setURIResolver(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::StoreUriResolver'} // java::lang::Object::jload('org::allbinary::data::tree::dom::StoreUriResolver'))->new($self->getTransformInfoInterface(), $self->getURIResolver()));
    return $self;
}

use java::lang::Object ();
# use javax::xml::transform::URIResolver ();
# lazy: use org::allbinary::data::tree::dom::BasicUriResolver ();
# lazy: use org::allbinary::data::tree::dom::StoreUriResolver ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::allbinary::logic::visual::transform::BasicTransformer ();

1;

