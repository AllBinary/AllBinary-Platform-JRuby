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
# package org.allbinary.logic.string

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module StringPackage

class StringValidationUtil
    attr_accessor :stringUtil, :tsUtil

    def jfields_org_allbinary_logic_string_StringValidationUtil
        @stringUtil = StringUtil.getInstance()
        @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_string_StringValidationUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_string_StringValidationUtil
    end
    

    def containsSpaces(value)
        if value.indexOf(" ") >= 0
            return true
        end
        return false
    end
    

    def isNumber(value)
        numberOfDecimalPoints = 0
        index = 0
        while index < value.length
            digit = value[index]
            if !(self.isNumberFromChar(digit)) && digit != "."
                return false
            end
            if digit == "."
                numberOfDecimalPoints = ((((numberOfDecimalPoints + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if numberOfDecimalPoints > 1
                    return false
                end
            end
            index += 1
        end
        return true
    end
    

    def isNumberFromChar(digit)
        if digit != "0" && digit != "1" && digit != "2" && digit != "3" && digit != "4" && digit != "5" && digit != "6" && digit != "7" && digit != "8" && digit != "9"
            return false
        end
        return true
    end
    

    def isValidRequired(value, min, max)
        if value.length < min || value.length > max
            return false
        end
        return true
    end
    

    def isValidRequiredNumber(value, min, max)
        if self.isEmpty(value) || value.length < min || value.length > max
            return false
        end
        if !(self.isNumber(value))
            return false
        end
        return true
    end
    

    def isValidNotRequired(value, min, max)
        if value.length > 0
            if value.length < min || value.length > max
                return false
            end
        end
        return true
    end
    

    def isValidNotRequiredNumber(value, min, max)
        if value.length > 0
            if @tsUtil.compareTo(value, @stringUtil.NULL_STRING) == 0 || value.length < min || value.length > max
                return false
            end
            if !(self.isNumber(value))
                return false
            end
        end
        return true
    end
    

    def isEmpty(string)
        if @tsUtil.compareTo(string, @stringUtil.NULL_STRING) != 0 && @tsUtil.compareTo(string, @stringUtil.EMPTY_STRING) != 0
            return false
        else
            return true
        end
    end

    def self.instance()
        StringValidationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_string_StringValidationUtil_instance) ? @@jfields_org_allbinary_logic_string_StringValidationUtil_instance : nil
    end

    def self.instance=(value)
        StringValidationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_string_StringValidationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_string_StringValidationUtil_instance = StringValidationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            StringValidationUtil.java_static_fields
            return StringValidationUtil.const_get(name, false) if StringValidationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false)

begin
    StringValidationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

