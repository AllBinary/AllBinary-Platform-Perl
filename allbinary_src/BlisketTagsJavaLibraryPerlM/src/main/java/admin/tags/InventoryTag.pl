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

package admin::tags::InventoryTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::tags::TableTag';


sub _init_fields {
    my ($self) = @_;
    $self->{storeName} = undef unless exists $self->{storeName};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->setTagHelperFactory('admin::taghelpers::InventoryHelperFactory'->new());
        $self->setTagRequestHelperFactory('admin::taghelpers::InventoryRequestHelperFactory'->new());
    return $self;
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
        $self->{storeName} = $value;
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if ($self->isEnabled()) {
                if (defined($self->getCommand())) {
                    if ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::BACKUP // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'BACKUP'))) != 0 && $self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::RESTORE // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'RESTORE'))) != 0 && $self->getCommand()->compareTo($self->{commonStrings}->{CREATE}) != 0 && $self->getCommand()->compareTo($self->{commonStrings}->{DROP}) != 0) {
                        my $parentTag = $self->getParent();
                        'admin::tags::ParentInventoryTagHelper'->getInstance()->isValid($self, $parentTag);
                        $self->getPropertiesHashMap()->put(($admin::tags::AbTagData::PARENT // java::lang::Object::jstatic('admin::tags::AbTagData', 'PARENT')), $parentTag);
                        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $self->{storeName});
                    }
                    return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::InventoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::InventoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::servlet::jsp::JspTagException ();
# use javax::servlet::jsp::tagext::Tag ();
use admin::taghelpers::InventoryHelperFactory ();
use admin::taghelpers::InventoryRequestHelperFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::globals::GLOBALS2 ();
use admin::tags::TableTag ();
use admin::tags::ParentInventoryTagHelper ();
use admin::tags::AbTagData ();

1;

