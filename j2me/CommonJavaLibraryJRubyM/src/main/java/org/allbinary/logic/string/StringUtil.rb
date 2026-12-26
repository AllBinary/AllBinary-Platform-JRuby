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
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsConstructor"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module Logic; module StringPackage

class StringUtil
    attr_accessor :INIT_STRING, :NULL_STRING, :EMPTY_STRING, :ONE_EMPTY_STRING_ARRAY, :ONE_EMPTY_STRING_ARRAY_OF_ARRAYS, :stringArray

    def jfields_org_allbinary_logic_string_StringUtil
        @INIT_STRING = String.new("")
        @NULL_STRING = "null"
        @EMPTY_STRING = ""
        @ONE_EMPTY_STRING_ARRAY = [@EMPTY_STRING]
        @ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = Array.new(0) { Array.new(0, nil) }
        @stringArray = Array.new(0, nil)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_string_StringUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_string_StringUtil
    end
    

    def getNonNull(string)
        return string
    end
    

    def getArrayInstance()
        return @stringArray
    end
    

    def count(string, aChar)
        count = 0
        size = string.length
        index = 0
        while index < size
            if string[index] == aChar
                count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index += 1
        end
        return count
    end
    

    def toString(anyType)
        if anyType != nil
            return anyType.to_s
        else
            return @NULL_STRING
        end
    end

    def self.instance()
        StringUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_string_StringUtil_instance) ? @@jfields_org_allbinary_logic_string_StringUtil_instance : nil
    end

    def self.instance=(value)
        StringUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_string_StringUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_string_StringUtil_instance = StringUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            StringUtil.java_static_fields
            return StringUtil.const_get(name, false) if StringUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    StringUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

