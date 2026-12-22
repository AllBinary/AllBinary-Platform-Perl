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

package admin::tags::TableTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::PropertiesTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{enabled} = undef unless exists $self->{enabled};
    $self->{tagHelperFactoryInterface} = undef unless exists $self->{tagHelperFactoryInterface};
    $self->{tagRequestHelperFactoryInterface} = undef unless exists $self->{tagRequestHelperFactoryInterface};
    $self->{requestObject} = undef unless exists $self->{requestObject};
    $self->{current} = undef unless exists $self->{current};
    $self->{total} = undef unless exists $self->{total};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub setIsSelected {
    my ($self, $enabled) = @_;
    return $self->SUPER::setIsSelected(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setIsSelected');
        $self->{enabled} = $enabled;
}


# throws Exception
sub isEnabled {
    my ($self) = @_;
    return $self->SUPER::isEnabled(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isEnabled');
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{enabled}))) {
            if (($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanUtil'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanUtil'))->getInstance()->getFromString($self->{enabled}) || ($self->{enabled} cmp "on") == 0) {
                return 1;
            }
        }
        return 0;
}


sub setTagHelperFactory {
    my ($self, $tagHelperFactoryInterface) = @_;
    return $self->SUPER::setTagHelperFactory(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTagHelperFactory');
        $self->{tagHelperFactoryInterface} = $tagHelperFactoryInterface;
}


sub getTagHelperFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getTagHelperFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTagHelperFactoryInterface');
        return $self->{tagHelperFactoryInterface};
}


sub setTagRequestHelperFactory {
    my ($self, $tagHelperFactoryInterface) = @_;
    return $self->SUPER::setTagRequestHelperFactory(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTagRequestHelperFactory');
        $self->{tagRequestHelperFactoryInterface} = $tagHelperFactoryInterface;
}


sub getTagRequestHelperFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getTagRequestHelperFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTagRequestHelperFactoryInterface');
        return $self->{tagRequestHelperFactoryInterface};
}


sub setCurrent {
    my ($self, $current) = @_;
    return $self->SUPER::setCurrent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCurrent');
        $self->{current} = $current;
}


sub getCurrent {
    my ($self) = @_;
    return $self->SUPER::getCurrent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrent');
        return $self->{current};
}


sub setTotal {
    my ($self, $total) = @_;
    return $self->SUPER::setTotal(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTotal');
        $self->{total} = $total;
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
        return $self->{total};
}


# throws LicensingException
sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        try {
            my $anyType = $self->getTagHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("drop", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to drop table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{DROP}, $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub create {
    my ($self) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::create');
        try {
            my $anyType = $self->getTagHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("create", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to create table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "create()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub restore {
    my ($self) = @_;
    return $self->SUPER::restore(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::restore');
        try {
            my $anyType = $self->getTagHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("restore", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to restore backup";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "restore()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub backup {
    my ($self) = @_;
    return $self->SUPER::backup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::backup');
        try {
            my $anyType = $self->getTagHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("backup", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to make backup";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backup()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub insert {
    my ($self) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::insert');
        try {
            my $helperClass = ref($self->{requestObject});
            my $method = $helperClass->getMethod("insert", undef);
            my $result = $method->invoke($self->{requestObject}, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to insert";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "insert()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub delete {
    my ($self) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::delete');
        try {
            my $helperClass = ref($self->{requestObject});
            my $method = $helperClass->getMethod($self->{commonStrings}->{delete}, undef);
            my $result = $method->invoke($self->{requestObject}, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to delete";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "delete()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        try {
            my $helperClass = ref($self->{requestObject});
            my $method = $helperClass->getMethod("update", undef);
            my $result = $method->invoke($self->{requestObject}, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to update";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "update()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                my $request = $self->{pageContext}->getRequest();
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("TableTag Helper: ");
                $stringBuffer->append(ref($self->getTagHelperFactoryInterface()));
                $stringBuffer->append(" Request URI: ");
                $stringBuffer->append($request->getRequestURI());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{tagStrings}->{DO_START_TAG});
            }
            if (defined($self->getTagRequestHelperFactoryInterface())) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                    $self->{logUtil}->putF("TableTag RequestHelper: " . (ref($self->getTagRequestHelperFactoryInterface()) // 'null'), $self, $self->{tagStrings}->{DO_START_TAG});
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                    $self->{logUtil}->putF("TableTag RequestHelper: null", $self, $self->{tagStrings}->{DO_START_TAG});
                }
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                $self->{logUtil}->putF("TableTag this.getCommand(): " . ($self->getCommand() // 'null'), $self, $self->{tagStrings}->{DO_START_TAG});
            }
            if ($self->isEnabled()) {
                if (defined($self->getCommand())) {
                    if ($self->getCommand()->compareTo($self->{commonStrings}->{INSERT}) == 0 || $self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance()->{INSERT_INTO}) == 0 || $self->getCommand()->compareTo($self->{commonStrings}->{DELETE}) == 0 || $self->getCommand()->compareTo($self->{commonStrings}->{UPDATE}) == 0 || $self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance()->{UPDATE}) == 0) {
                        $self->{requestObject} = $self->getTagRequestHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
                    }
                    if ($self->getCommand()->compareTo($self->{commonStrings}->{INSERT}) == 0 || $self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance()->{INSERT_INTO}) == 0) {
                        $self->insert();
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DELETE}) == 0) {
                        $self->delete();
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{UPDATE}) == 0 || $self->getCommand()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance()->{UPDATE}) == 0) {
                        $self->update();
                    }
                    if ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::BACKUP // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'BACKUP'))) == 0) {
                        my $output = $self->backup();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                        return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::RESTORE // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'RESTORE'))) == 0) {
                        $self->getPropertiesHashMap()->put("current", $self->getCurrent());
                        $self->getPropertiesHashMap()->put("total", $self->getTotal());
                        my $output = $self->restore();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                        return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DROP}) == 0) {
                        my $output = $self->drop();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                        return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{CREATE}) == 0) {
                        my $output = $self->create();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                        return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{INSERT}) == 0) {
                        my $output = $self->insert();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DELETE}) == 0) {
                        my $output = $self->delete();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                    } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{UPDATE}) == 0) {
                        my $output = $self->update();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print(($output // 'null') . "<br />");
                        }
                    }
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::TableTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::TagHelperFactoryInterface ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::sql::SqlStrings ();
# lazy: use org::allbinary::logic::java::bool::BooleanUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::PropertiesTag ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

