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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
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
        } catch ($e) {
            die $e;
        }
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
        } catch ($e) {
            die $e;
        }
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if ($self->isEnabled()) {
                if (defined($self->getCommand())) {
                    $self->getPropertiesHashMap()->put('org::allbinary::logic::visual::transform::info::TransformInfoData'->getInstance()->{TEMPLATEFILENAME}, $self->{xsl});
                    if ($self->getCommand()->compareTo('org::allbinary::business::category::CategoryData'->getInstance()->{VIEW}) == 0) {
                        my $output = $self->viewCategory();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print($output);
                        }
                    } elsif ($self->getCommand()->compareTo('org::allbinary::business::category::CategoryData'->getInstance()->{VIEW}) == 0) {
                        my $output = $self->viewCategories();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print($output);
                        }
                    } else {
                        return unpack('l', pack('L', ($self->SUPER::doStartTag()) & 0xffffffff));
                    }
                }
            }
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::CategoryTag', 'SKIP_BODY')) & 0xffffffff));
        } catch ($e) {
            'org::allbinary::logic::communication::http::request::AbResponseHandler'->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::CategoryTag', 'SKIP_BODY')) & 0xffffffff));
        }
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::CategoryHelperFactory ();
use admin::taghelpers::CategoryRequestHelperFactory ();
use org::allbinary::business::category::CategoryData ();
use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::LicensingException ();
use org::allbinary::logic::visual::transform::info::TransformInfoData ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::tags::TableTag ();

1;

