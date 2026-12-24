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

package tags::ValidationTransformTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::TransformTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{xslFile} = undef unless exists $self->{xslFile};
    $self->{logic} = 0 unless exists $self->{logic};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'logic'} = (0); my $self = $class->SUPER::new('taghelpers::ValidatedViewHelperFactory'->new());
    _init_fields($self);
        # super(...) made $self above
        $self->{logic} = 1;
    return $self;
}


sub setXsl {
    my ($self, $value) = @_;
    return $self->SUPER::setXsl(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setXsl');
        $self->{xslFile} = $value;
        $self->setTemplateFile($self->{xslFile});
}


sub setLogic {
    my ($self, $logic) = @_;
    return $self->SUPER::setLogic(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLogic');
        $self->{logic} = $logic;
}


# throws Exception
sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $helperClass = ref($self->getHelper());
            my $method = $helperClass->getMethod($self->{commonStrings}->{IS_VALID}, undef);
            my $result = $method->invoke($self->getHelper(), undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $addressHelperClass = ref($self->getHelper());
            my $method = $addressHelperClass->getMethod("validationInfo", undef);
            my $result = $method->invoke($self->getHelper(), undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "validationInfo()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                my $request = $self->{pageContext}->getRequest();
                $stringBuffer->append("ValidationViewTag Start For: ");
                $stringBuffer->append($self->getName());
                $stringBuffer->append("\nView FIle: ");
                $stringBuffer->append($self->getObjectFile());
                $stringBuffer->append("\nRequest URI: ");
                $stringBuffer->append($request->getRequestURI());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{tagStrings}->{DO_START_TAG});
            }
            $self->setHelper();
            if ($self->isValid()) {
                $self->SUPER::doStartTag();
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("View File: ");
                    $stringBuffer->append($self->getObjectFile());
                    $stringBuffer->append("\nLogic includes body if true=");
                    $stringBuffer->appendboolean($self->{logic});
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{tagStrings}->{DO_START_TAG});
                }
                if ($self->{logic}) {
                    return ((((java::lang::Object::jstatic('tags::ValidationTransformTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                } else {
                    return ((((java::lang::Object::jstatic('tags::ValidationTransformTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                }
            } else {
                $self->{pageContext}->getOut()->print($self->validationInfo());
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("View File: ");
                    $stringBuffer->append($self->getObjectFile());
                    $stringBuffer->append("\nisValid()=false");
                    $stringBuffer->append("\nLogic skips body if true=");
                    $stringBuffer->appendboolean($self->{logic});
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{tagStrings}->{DO_START_TAG});
                }
                if ($self->{logic}) {
                    return ((((java::lang::Object::jstatic('tags::ValidationTransformTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                } else {
                    return ((((java::lang::Object::jstatic('tags::ValidationTransformTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::ValidationTransformTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::ValidationTransformTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}


sub doEndTag {
    my ($self) = @_;
    return $self->SUPER::doEndTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doEndTag');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF("Tag Ended", $self, "doEndTag");
        }
        $self->{logic} = 1;
        return (((($self->SUPER::doEndTag()) & 4294967295) ^ 2147483648) - 2147483648);
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::JspTagException ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use taghelpers::ValidatedViewHelperFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use tags::TransformTag ();

1;

