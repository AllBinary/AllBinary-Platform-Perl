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

package admin::tags::MultipartRequestParamForwardTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::CustomTagSupport';


sub _init_fields {
    my ($self) = @_;
    $self->{page} = undef unless exists $self->{page};
    $self->{command} = undef unless exists $self->{command};
    $self->{paramVector} = undef unless exists $self->{paramVector};
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub setPage {
    my ($self, $page) = @_;
    return $self->SUPER::setPage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPage');
        $self->{page} = $page;
}


sub setCommand {
    my ($self, $command) = @_;
    return $self->SUPER::setCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCommand');
        $self->{command} = $command;
}


sub setParamVector {
    my ($self, $paramVector) = @_;
    return $self->SUPER::setParamVector(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setParamVector');
        $self->{paramVector} = $paramVector;
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            my $parentTag = $self->getParent();
            'admin::tags::ParentInventoryTagHelper'->getInstance()->isValid($self, $parentTag);
            my $hashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
            $hashMap->put(($admin::tags::AbTagData::PARENT // java::lang::Object::jstatic('admin::tags::AbTagData', 'PARENT')), $parentTag);
            my $multipartRequestParamForwardHelper = 'admin::taghelpers::MultipartRequestParamForwardHelper'->new($parentTag, $self->{page}, $self->{command}, $self->{paramVector}, $self->{pageContext});
            $multipartRequestParamForwardHelper->forward();
            return unpack('l', pack('L', (($javax::servlet::jsp::tagext::Tag::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::Tag', 'SKIP_BODY'))) & 0xffffffff));
        } catch ($e) {
            'org::allbinary::logic::communication::http::request::AbResponseHandler'->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return unpack('l', pack('L', (($javax::servlet::jsp::tagext::Tag::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::Tag', 'SKIP_BODY'))) & 0xffffffff));
        }
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::jsp::JspTagException ();
# use javax::servlet::jsp::tagext::Tag ();
use admin::taghelpers::MultipartRequestParamForwardHelper ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::CustomTagSupport ();
use tags::HelperTag ();
use admin::tags::ParentInventoryTagHelper ();
use admin::tags::AbTagData ();

1;

