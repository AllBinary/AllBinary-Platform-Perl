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

package admin::tags::UserTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::tags::TableTag';


sub _init_fields {
    my ($self) = @_;
    $self->{role} = undef unless exists $self->{role};
    $self->{enable} = undef unless exists $self->{enable};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setTagHelperFactory('admin::taghelpers::UserHelperFactory'->new());
        $self->setTagRequestHelperFactory('admin::taghelpers::UserHelperFactory'->new());
    return $self;
}


sub setRole {
    my ($self, $value) = @_;
    return $self->SUPER::setRole(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRole');
        $self->{role} = $value;
        $self->getPropertiesHashMap()->put(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME')), $self->{role});
}


sub setEnable {
    my ($self, $value) = @_;
    return $self->SUPER::setEnable(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setEnable');
        $self->{enable} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}, $self->{enable});
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if ($self->isEnabled()) {
                return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
            }
            return ((((java::lang::Object::jstatic('admin::tags::UserTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::UserTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::UserHelperFactory ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::role::UserRoleData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use admin::tags::TableTag ();

1;

