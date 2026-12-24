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

package org::allbinary::logic::string::regex::replace::Replace;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{j2seUtil} = ($java::lang::Object::jloaded{'org::allbinary::J2SEUtil'} // java::lang::Object::jload('org::allbinary::J2SEUtil'))->getInstance();
    $self->{REPLACERS_} = "Replacers: ";
    $self->{ALL} = "all";
    $self->{FOUND_KEY} = "found key total: ";
    $self->{hashMap} = undef unless exists $self->{hashMap};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of Replace takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return _new2_2($class, @arguments);
}


sub _new2_1 {
    my ($class, $key, $value) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{hashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{hashMap}->put([$key], [$value]);
    return $self;
}


sub _new2_2 {
    my ($class, $keys, $values) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{hashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{hashMap}->put($keys, $values);
    return $self;
}


sub _new1 {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{hashMap} = $hashMap;
    return $self;
}


sub all {
    my ($self, $replace) = @_;
        return $self->upTo($replace, (-2147483648));
}


sub upTo {
    my ($self, $replace, $total) = @_;
        my $newStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $totalNumberOfReplaces = 0;
        my $keys = undef;
        my $values = undef;
        my $keyArray = $self->{j2seUtil}->getHashMapAsArray($self->{hashMap});
        my $size = scalar(@{$keyArray});
        for (my $index2 = 0; $index2 < $size; $index2++) {
            $keys = $keyArray->[$index2];
            $values = $self->{hashMap}->get($keys);
            my $foundTotal = 0;
            my $index = 0;
            my $nextKey = undef;
            my $end = 0;
            my $nextSecondKey = undef;
            my $begin2 = 0;
            while ($index < length($replace)) {
                my $begin = index($replace, $keys->[0], $index);
                if ($begin != -1) {
                    $foundTotal = do { use integer; $foundTotal + 1 };
                    if (do { use integer; $foundTotal % 100 } == 0) {
                        print(($self->{FOUND_KEY} // 'null') . $foundTotal, "\n");
                    }
                    $nextKey = $keys->[0];
                    $end = (((($begin + length($nextKey)) & 4294967295) ^ 2147483648) - 2147483648);
                    $newStringBuffer->delete(0, java::lang::Object::jstring_call($newStringBuffer, 'length'));
                    $newStringBuffer->append((($begin) <= length($replace) && ($begin) >= 0 ? substr($replace, 0, ($begin)) : java::lang::Object::jsubstring($replace, 0, ($begin))));
                    $newStringBuffer->append($values->[0]);
                    $index = java::lang::Object::jstring_call($newStringBuffer, 'length');
                    $newStringBuffer->append((($end) >= 0 && (length($replace)) <= length($replace) && ($end) <= (length($replace)) ? substr($replace, ($end), (length($replace)) - ($end)) : java::lang::Object::jsubstring($replace, ($end), (length($replace)))));
                    $replace = java::lang::Object::jstring($newStringBuffer);
                    if (scalar(@{$keys}) > 1) {
                        $nextSecondKey = $keys->[1];
                        $begin2 = index($replace, $nextSecondKey, $index);
                        if ($begin2 != -1) {
                            my $end2 = (((($begin2 + length($nextSecondKey)) & 4294967295) ^ 2147483648) - 2147483648);
                            $newStringBuffer->delete(0, java::lang::Object::jstring_call($newStringBuffer, 'length'));
                            $newStringBuffer->append((($begin2) <= length($replace) && ($begin2) >= 0 ? substr($replace, 0, ($begin2)) : java::lang::Object::jsubstring($replace, 0, ($begin2))));
                            $newStringBuffer->append($values->[1]);
                            $index = java::lang::Object::jstring_call($newStringBuffer, 'length');
                            $newStringBuffer->append((($end2) >= 0 && (length($replace)) <= length($replace) && ($end2) <= (length($replace)) ? substr($replace, ($end2), (length($replace)) - ($end2)) : java::lang::Object::jsubstring($replace, ($end2), (length($replace)))));
                            $replace = java::lang::Object::jstring($newStringBuffer);
                        }
                    }
                    (++$totalNumberOfReplaces > 2147483647 && ($totalNumberOfReplaces = -2147483648));
                    if ($total != (-2147483648) && $totalNumberOfReplaces >= $total) {
                        last;
                    }
                } else {
                    last;
                }
            }
        }
        if ($totalNumberOfReplaces > 0) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{REPLACE})) {
                $self->{logUtil}->putF("Total Number Of Replaces: " . $totalNumberOfReplaces, $self, $self->{ALL});
            }
        }
        return $replace;
}


sub line {
    my ($self, $replace) = @_;
        my $newStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $totalNumberOfReplaces = 0;
        my $key = undef;
        my $value = undef;
        my $keyArray = $self->{j2seUtil}->getHashMapAsArray($self->{hashMap});
        my $size = scalar(@{$keyArray});
        for (my $index2 = 0; $index2 < $size; $index2++) {
            $key = $keyArray->[$index2];
            $value = $self->{hashMap}->get($key);
            my $index = 0;
            while ($index < length($replace)) {
                $newStringBuffer->delete(0, java::lang::Object::jstring_call($newStringBuffer, 'length'));
                my $begin = index($replace, $key, $index);
                if ($begin != -1) {
                    print($self->{FOUND_KEY}, "\n");
                    my $end = index($replace, "\n", (((($begin + length($key)) & 4294967295) ^ 2147483648) - 2147483648)) + 1;
                    if ($end >= 0) {
                        $newStringBuffer->append((($begin) <= length($replace) && ($begin) >= 0 ? substr($replace, 0, ($begin)) : java::lang::Object::jsubstring($replace, 0, ($begin))));
                        $index = java::lang::Object::jstring_call($newStringBuffer, 'length');
                        $newStringBuffer->append((($end) >= 0 && (length($replace)) <= length($replace) && ($end) <= (length($replace)) ? substr($replace, ($end), (length($replace)) - ($end)) : java::lang::Object::jsubstring($replace, ($end), (length($replace)))));
                        $replace = java::lang::Object::jstring($newStringBuffer);
                        (++$totalNumberOfReplaces > 2147483647 && ($totalNumberOfReplaces = -2147483648));
                    }
                } else {
                    last;
                }
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{REPLACE})) {
            $self->{logUtil}->putF("Total Number Of Replaces: " . $totalNumberOfReplaces, $self, $self->{ALL});
        }
        return $replace;
}


sub main {
    my ($class, $args) = @_;
        try {
            my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
            my $appUrlGlobals = ($java::lang::Object::jloaded{'org::allbinary::globals::AppUrlGlobals'} // java::lang::Object::jload('org::allbinary::globals::AppUrlGlobals'))->new();
            $appUrlGlobals->setWebappPath("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools");
            ($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->init($appUrlGlobals);
            my $testString = "\"super gun\" big tank \"goodgunriflegun";
            my $replace = 'org::allbinary::logic::string::regex::replace::Replace'->_new2_1("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz");
            print("Old String: " . ($testString // 'null'), "\n");
            $testString = $replace->all($testString);
            print("New String: " . ($testString // 'null'), "\n");
            my $replaceCat = 'org::allbinary::logic::string::regex::replace::Replace'->_new2_1("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", $stringUtil->{EMPTY_STRING});
            $testString = $replaceCat->all($testString);
            print("New String: " . ($testString // 'null'), "\n");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::J2SEUtil ();
# lazy: use org::allbinary::globals::AppUrlGlobals ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use java::lang::System ();

1;

