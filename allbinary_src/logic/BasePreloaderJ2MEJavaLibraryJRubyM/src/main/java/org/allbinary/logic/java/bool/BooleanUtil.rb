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
# package org.allbinary.logic.java.bool

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Java; module Bool

class BooleanUtil
    attr_accessor :tsUtil

    def jfields_org_allbinary_logic_java_bool_BooleanUtil
        @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_java_bool_BooleanUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_java_bool_BooleanUtil
    end
    

    # throws Exception
    def getFromString(booleanString)
        stringValidationUtil = ::Org::Allbinary::Logic::StringPackage::StringValidationUtil.getInstance()
        booleanFactory = BooleanFactory.getInstance()
        if stringValidationUtil.isEmpty(booleanString)
            return false
        end
        booleanStringLowerCase = booleanString.downcase
        if @tsUtil.compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0
            return true
        elsif @tsUtil.compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0
            return false
        else
            raise StandardError.new("Invalid booleanString - Must be true or false")
        end
    end
    

    # throws Exception
    def isStringBoolean(booleanString)
        booleanFactory = BooleanFactory.getInstance()
        booleanStringLowerCase = booleanString.downcase
        if (booleanStringLowerCase <=> booleanFactory.TRUE_STRING) == 0 || (booleanStringLowerCase <=> booleanFactory.FALSE_STRING) == 0
            return true
        end
        return false
    end
    

    def toStringFromBooleanArray(booleanArray)
        stringMaker = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        size = booleanArray.length
        index = 0
        while index < size
            stringMaker.appendboolean(booleanArray[index])
            index += 1
        end
        return stringMaker.to_s
    end

    def self.instance()
        BooleanUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_java_bool_BooleanUtil_instance) ? @@jfields_org_allbinary_logic_java_bool_BooleanUtil_instance : nil
    end

    def self.instance=(value)
        BooleanUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_java_bool_BooleanUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_java_bool_BooleanUtil_instance = BooleanUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BooleanUtil.java_static_fields
            return BooleanUtil.const_get(name, false) if BooleanUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringValidationUtil, "org/allbinary/logic/string/StringValidationUtil" unless const_defined?(:StringValidationUtil, false); end; end; end; end
autoload :BooleanFactory, "org/allbinary/logic/java/bool/BooleanFactory" unless const_defined?(:BooleanFactory, false)

begin
    BooleanUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

