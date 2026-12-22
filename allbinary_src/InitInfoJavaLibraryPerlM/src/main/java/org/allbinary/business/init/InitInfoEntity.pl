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

package org::allbinary::business::init::InitInfoEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::init::InitSql';


sub _init_fields {
    my ($self) = @_;
    $self->{NAME} = "InitInfoEntity";
    $self->{NOTHING} = "NOTHING";
    $self->{tableName} = "initdata";
    $self->{tableData} = undef unless exists $self->{tableData};
    $self->{NOT_IN_DB} = "Not In DB";
    $self->{METHOD_GET} = "get()";
    $self->{METHOD_IS} = "is()";
    $self->{METHOD_ADD} = "add()";
    $self->{CREATED_SUCCESS} = " Created Successfully";
    $self->{FAILED_TO_CREATE} = "Failed to create ";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{START});
        $stringBuffer->append($self->{NOTHING});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->{TESTING});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->{TESTHTMLPATH});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->{MAINPATH});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{sqlStrings}->{PRIMARY_KEY});
        $stringBuffer->append($self->{NOTHING});
        $stringBuffer->append($self->{sqlStrings}->{END});
        $self->{tableData} = java::lang::Object::jstring($stringBuffer);
        $self->setTable($self->{tableName});
    return $self;
}


sub get {
    my ($self) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::get');
        try {
            my $keyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $keyAndValue->put($self->{NOTHING}, $self->{NOTHING});
            my $hashMap = $self->getRow($keyAndValue);
            if (defined($hashMap)) {
                ($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->set($hashMap);
                return 1;
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{NOT_IN_DB}, $self->{NAME}, $self->{METHOD_GET});
                }
                return 0;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{NAME}, $self->{METHOD_GET}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub is {
    my ($self) = @_;
    return $self->SUPER::is(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::is');
        try {
            my $keyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $keyAndValue->put($self->{NOTHING}, $self->{NOTHING});
            my $hashMap = $self->getRow($keyAndValue);
            if (defined($hashMap)) {
                return 1;
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{NOT_IN_DB}, $self->{NAME}, $self->{METHOD_IS});
                }
                return 0;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{NAME}, $self->{METHOD_IS}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->updateWhere($self->{NOTHING}, $self->{NOTHING}, ($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->toHashMap());
}


sub add {
    my ($self) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::add');
        try {
            my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $values->add($self->{NOTHING});
            $values->add(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->getTesting());
            $values->add(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->getTestHtmlPath());
            $values->add(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->getMainPath());
            $self->insert($values);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{NAME}, $self->{METHOD_ADD}, $e);
            }
            } else { die $jexception; }}
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        if ($self->SUPER::createTable($self->{tableData})) {
            return ($self->{tableName} // 'null') . ($self->{CREATED_SUCCESS} // 'null');
        } else {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{FAILED_TO_CREATE});
            $stringBuffer->append($self->{tableData});
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
            return java::lang::Object::jstring($stringBuffer);
        }
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::business::init::InitSql ();
# lazy: use org::allbinary::business::init::InitInfo ();

1;

