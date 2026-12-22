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

package tags::admin::storefront::StoreFrontTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::StoreValidationTransformTag';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (defined($self->getCommand())) {
                if ($self->getCommand()->compareTo($self->{commonStrings}->{INSERT}) == 0) {
                    $self->setName("Add Validation StoreFront View");
                    $self->setObjectFile("views.admin.storefront.AddValidationStoreFrontView");
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::VIEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEW'))) == 0) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "View not implemented");
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::EDIT // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'EDIT'))) == 0) {
                    $self->setName("Edit Validation StoreFront View");
                    $self->setObjectFile("views.admin.storefront.EditValidationStoreFrontView");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{UPDATE}) == 0) {
                    $self->setName("Update Validation StoreFront View");
                    $self->setObjectFile("views.admin.storefront.UpdateValidationStoreFrontView");
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DELETE}) == 0) {
                    $self->setName("Delete Validation StoreFront View");
                    $self->setObjectFile("views.admin.storefront.DeleteValidationStoreFrontView");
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
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::admin::storefront::StoreFrontTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::admin::storefront::StoreFrontTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::servlet::jsp::JspTagException ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::StoreValidationTransformTag ();
use org::allbinary::globals::GLOBALS2 ();

1;

