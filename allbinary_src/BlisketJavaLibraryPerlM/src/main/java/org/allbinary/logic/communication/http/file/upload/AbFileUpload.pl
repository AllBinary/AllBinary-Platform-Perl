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

package org::allbinary::logic::communication::http::file::upload::AbFileUpload;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::apache::commons::fileupload::FileUpload';



sub new {
    my ($class, $fileItemFactory) = @_;
    my $self = $class->SUPER::new($fileItemFactory);
        # super(...) made $self above
    return $self;
}


# throws FileUploadException, IOException
sub getItemIterator_jsig_HttpServletRequest {
    my ($self, $request) = @_;
    return $self->SUPER::getItemIterator(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getItemIterator');
        return $self->SUPER::getItemIterator(($java::lang::Object::jloaded{'org::apache::commons::fileupload::servlet::ServletRequestContext'} // java::lang::Object::jload('org::apache::commons::fileupload::servlet::ServletRequestContext'))->new($request));
}

sub getItemIterator {
return $_[0]->getItemIterator_jsig_HttpServletRequest(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || (ref($_[1]) && ref($_[1]) ne 'ARRAY'));
return $_[0]->SUPER::getItemIterator(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::apache::commons::fileupload::RequestContext'));
    return $_[0]->SUPER::getItemIterator(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::getItemIterator');
    return $_[0]->getItemIterator_jsig_HttpServletRequest(@_[1..$#_]);
}

use java::lang::Object ();
# use java::io::IOException ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::apache::commons::fileupload::FileItemFactory ();
# lazy: use org::apache::commons::fileupload::FileItemIterator ();
use org::apache::commons::fileupload::FileUpload ();
# lazy: use org::apache::commons::fileupload::FileUploadException ();
# lazy: use org::apache::commons::fileupload::servlet::ServletRequestContext ();

1;

