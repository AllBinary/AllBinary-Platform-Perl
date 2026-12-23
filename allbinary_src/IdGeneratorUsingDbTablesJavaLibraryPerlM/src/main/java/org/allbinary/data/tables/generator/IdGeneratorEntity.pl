# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

package org::allbinary::data::tables::generator::IdGeneratorEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::generator::IdGeneratorEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "idgenerator";
    $self->{tableData} = undef unless exists $self->{tableData};
    $self->{NAME} = "NAME";
    $self->{VALUE} = "VALUE";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->{tableData} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{tableName})->append($self->{sqlStrings}->{START})->append($self->{NAME})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append($self->{VALUE})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append($self->{NAME})->append($self->{sqlStrings}->{END}));
        $self->SUPER::setTableName($self->{tableName});
    return $self;
}


# throws Exception
sub get {
    my ($self, $name) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $keysAndValues->put($self->{NAME}, $name);
        my $hashMap = $self->SUPER::getRow($keysAndValues);
        if ((($hashMap->get($self->{NAME})) cmp $name) != 0) {
            die java::lang::Throwable::jnew('java::lang::Exception', "results do not match");
        }
        my $value = $hashMap->get($self->{VALUE});
        return java::lang::Object::jparse_int($value);
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        try {
            $self->SUPER::insert($values);
            $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::generator::IdGeneratorEntity', 'INSERT'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::generator::IdGeneratorEntity', 'INSERT'), $e);
            } else { die $jexception; }}
}


sub delete {
    my ($self, $value) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        try {
            $self->SUPER::deleteWhere($self->{NAME}, $value);
            $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, $self->{commonStrings}->{delete});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{delete}, $e);
            } else { die $jexception; }}
}


sub update_j2 {
    my ($self, $name, $value) = @_;
        my $map = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $map->put($self->{NAME}, $name);
        $map->put($self->{VALUE}, ("" . ($value)));
        $self->update($map);
}


sub update_j1 {
    my ($self, $hashMap) = @_;
        $self->SUPER::updateWhere($self->{NAME}, $hashMap->get($self->{NAME}), $hashMap);
}

sub update {
    my ($invocant, @arguments) = @_;
    return update_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return update_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::update(@arguments) if __PACKAGE__->can('SUPER::update');
    die "No method update takes " . scalar(@arguments) . " arguments";
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        my $returnStr = $self->SUPER::createTable($self->{tableData});
        return $returnStr;
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        return $self->SUPER::dropTable();
}


sub deleteWhere {
    my ($self, $key, $value) = @_;
    return $self->SUPER::deleteWhere(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::deleteWhere');
        $self->SUPER::deleteWhere($key, $value);
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::data::tables::generator::IdGeneratorEntityInterface ();

1;

