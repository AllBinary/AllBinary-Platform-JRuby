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
# frozen_string_literal: false
# package org.allbinary.logic.java.anyType

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Java; module AnyType

class InterfaceUtil
    

    def initialize()
    end
    

    def self.viewAll(myClass, lineBreak)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        interfaces = myClass.getInterfaces()
        stringBuffer.append(lineBreak)
        stringBuffer.append("Interfaces: ")
        stringBuffer.append(lineBreak)
        index = 0
        while index < interfaces.length
            stringBuffer.append("Interface: ")
            stringBuffer.append(interfaces[index].getName())
            stringBuffer.append(lineBreak)
            index += 1
        end
        return stringBuffer.to_s
    end
    

    def self.getClass(interfaceName, interfaces)
        if interfaceName != nil && !(interfaces).equal?(nil) && interfaces.length > 0
            index = 0
            while index < interfaces.length
                if interfaces[index].getName().indexOf(interfaceName) >= 0
                    return interfaces[index]
                end
                index += 1
            end
        end
        return nil
    end
    

    def self.isImplemented_j2_1(clazz, anyType)
        classes = anyType.class.getInterfaces()
        index = 0
        while index < classes.length
            if clazz.java_name.compareTo(classes[index].getName()) == 0
                return true
            end
            index += 1
        end
        return false
    end
    

    def self.isImplemented_j2_2(className, anyType)
        classes = anyType.class.getInterfaces()
        index = 0
        while index < classes.length
            if classes[index].getName().indexOf(className) == 0
                return true
            end
            index += 1
        end
        return false
    end

    def self.isImplemented(*java_overload_args)
        return isImplemented_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method isImplemented takes #{java_overload_args.length} arguments"
    end

    def self.isImplemented_j2(*java_overload_args)
        return isImplemented_j2_1(*java_overload_args) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array))
        return isImplemented_j2_2(*java_overload_args)
    end
    

    def self.isImplementedView(clazz, anyType)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        classes = anyType.class.getInterfaces()
        stringBuffer.append("isImplementedView: \n")
        index = 0
        while index < classes.length
            stringBuffer.append(clazz.java_name)
            stringBuffer.append(" should be = ")
            stringBuffer.append(classes[index].getName())
            stringBuffer.append(classes[index].getName())
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().NEW_LINE)
            index += 1
        end
        return stringBuffer.to_s
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end

end; end; end; end; end

