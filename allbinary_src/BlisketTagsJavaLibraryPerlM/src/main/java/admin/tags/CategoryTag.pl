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

package admin::tags::CategoryTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::tags::TableTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{xsl} = undef unless exists $self->{xsl};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setTagHelperFactory('admin::taghelpers::CategoryHelperFactory'->new());
        $self->setTagRequestHelperFactory('admin::taghelpers::CategoryRequestHelperFactory'->new());
    return $self;
}


sub setXsl {
    my ($self, $value) = @_;
    return $self->SUPER::setXsl(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setXsl');
        $self->{xsl} = $value;
}


# throws LicensingException
sub viewCategory {
    my ($self) = @_;
    return $self->SUPER::viewCategory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::viewCategory');
        try {
            my $anyType = 'admin::taghelpers::CategoryRequestHelperFactory'->new()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $helperClass = ref($anyType);
            my $method = $helperClass->getMethod("viewCategory", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to view a Category";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "viewCategory()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub viewCategories {
    my ($self) = @_;
    return $self->SUPER::viewCategories(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::viewCategories');
        try {
            my $anyType = 'admin::taghelpers::CategoryRequestHelperFactory'->new()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $helperClass = ref($anyType);
            my $method = $helperClass->getMethod("viewCategories", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to view a Categories";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "viewCategories()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if ($self->isEnabled()) {
                if (defined($self->getCommand())) {
                    $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{TEMPLATEFILENAME}, $self->{xsl});
                    if ($self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{VIEW}) == 0) {
                        my $output = $self->viewCategory();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print($output);
                        }
                    } elsif ($self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{VIEW}) == 0) {
                        my $output = $self->viewCategories();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print($output);
                        }
                    } else {
                        return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::CategoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::CategoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::CategoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::CategoryHelperFactory ();
use admin::taghelpers::CategoryRequestHelperFactory ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::tags::TableTag ();

1;

