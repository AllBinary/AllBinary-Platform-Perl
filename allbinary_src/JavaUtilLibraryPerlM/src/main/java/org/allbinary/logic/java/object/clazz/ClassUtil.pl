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

package org::allbinary::logic::java::anyType::clazz::ClassUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub viewAll_j2_1 {
    my ($class, $anyType, $lineBreak) = @_;
        if (defined($anyType)) {
            return 'org::allbinary::logic::java::anyType::clazz::ClassUtil'->viewAll(ref($anyType), $lineBreak);
        } else {
            return "Object Null";
        }
}
BEGIN { *viewAll_jsig_Object_String = \&viewAll_j2_1; }


sub viewAll_j2_2 {
    my ($class, $myClass, $lineBreak) = @_;
        if (defined($myClass)) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $classes = $myClass->getClasses();
            $stringBuffer->append($lineBreak);
            $stringBuffer->append("Class: ");
            $stringBuffer->append((($myClass) =~ s/::/./gr));
            $stringBuffer->append(" uses ");
            $stringBuffer->appendint(scalar(@{$classes}));
            $stringBuffer->append(" other classes");
            $stringBuffer->append($lineBreak);
            $stringBuffer->append($lineBreak);
            $stringBuffer->append("Classes: ");
            $stringBuffer->append($lineBreak);
            for (my $index = 0; $index < scalar(@{$classes}); $index++) {
                $stringBuffer->append("Class: ");
                $stringBuffer->append($classes->[$index]->getName());
                $stringBuffer->append($lineBreak);
            }
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::InterfaceUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::InterfaceUtil'))->viewAll($myClass, $lineBreak));
            $stringBuffer->append($lineBreak);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::ConstructorUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::ConstructorUtil'))->viewAll($myClass, $lineBreak));
            $stringBuffer->append($lineBreak);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::MethodUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::MethodUtil'))->viewAll($myClass, $lineBreak));
            return java::lang::Object::jstring($stringBuffer);
        } else {
            return "Class Null";
        }
}
BEGIN { *viewAll_jsig_Class_String = \&viewAll_j2_2; }

sub viewAll {
    my ($invocant, @arguments) = @_;
    return viewAll_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method viewAll takes " . scalar(@arguments) . " arguments";
}

sub viewAll_j2 {
    my ($invocant, @arguments) = @_;
    return viewAll_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && !ref($arguments[1]);
    return viewAll_j2_2($invocant, @arguments);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::java::anyType::ConstructorUtil ();
# lazy: use org::allbinary::logic::java::anyType::InterfaceUtil ();
# lazy: use org::allbinary::logic::java::anyType::MethodUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

