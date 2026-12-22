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

package tags::admin::UserTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::StoreValidationTransformTag';


sub _init_fields {
    my ($self) = @_;
    $self->{role} = undef unless exists $self->{role};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub setRole {
    my ($self, $value) = @_;
    return $self->SUPER::setRole(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRole');
        $self->{role} = $value;
        $self->getPropertiesHashMap()->put(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME')), $self->{role});
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (defined($self->getCommand())) {
                if ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::NEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'NEW'))) == 0) {
                    $self->setName("New User View");
                    $self->setObjectFile("views.admin.user.NewUserView");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{INSERT}) == 0 || $self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance()->{INSERT_INTO}) == 0) {
                    $self->setName("Add Validation User View");
                    $self->setObjectFile("views.admin.user.AddValidationUserView");
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::VIEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEW'))) == 0) {
                    $self->setName("Validation User View");
                    $self->setObjectFile("views.admin.user.ViewValidationUserView");
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::EDIT // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'EDIT'))) == 0) {
                    $self->setName("Validation User View");
                    $self->setObjectFile("views.admin.user.EditValidationUserView");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{UPDATE}) == 0 || $self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance()->{UPDATE}) == 0) {
                    $self->setName("Update Validation User View");
                    $self->setObjectFile("views.admin.user.UpdateValidationUserView");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DELETE}) == 0) {
                    $self->setName("Delete Validation User View");
                    $self->setObjectFile("views.admin.user.DeleteValidationUserView");
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::BACKUP // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'BACKUP'))) == 0) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "View not implemented");
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::RESTORE // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'RESTORE'))) == 0) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "View not implemented");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DROP}) == 0) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "View not implemented");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{CREATE}) == 0) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "View not implemented");
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "No Such View Command: " . ($self->getCommand() // 'null'));
                }
                return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "Command Null");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::admin::UserTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::servlet::jsp::JspTagException ();
use org::allbinary::business::user::role::UserRoleData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::sql::SqlStrings ();
use tags::StoreValidationTransformTag ();
use org::allbinary::globals::GLOBALS2 ();

1;

