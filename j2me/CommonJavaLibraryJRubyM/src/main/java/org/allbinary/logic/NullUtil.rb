# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"

module ::Org; module Allbinary; module Logic

#ActualPlatform
class NullUtil
    attr_accessor :NULL_OBJECT, :NULL_CLASS, :NULL_OBJECT_ARRAY, :NULL_CHAR_ARRAY, :NULL_BYTE_ARRAY, :NULL_SHORT_ARRAY_ARRAY, :NULL_INT_ARRAY, :NULL_INT_ARRAY_ARRAY, :NULL_INT_ARRAY_ARRAY_ARRAY, :NULL_FLOAT_ARRAY

    def jfields_org_allbinary_logic_NullUtil
        @NULL_OBJECT = Object.new
        @NULL_CLASS = @NULL_OBJECT.class
        @NULL_OBJECT_ARRAY = Array.new(0, nil)
        @NULL_CHAR_ARRAY = (Array.new(0, "\0")).tap { |java_array| java_array.instance_variable_set(:@java_component, :C) }
        @NULL_BYTE_ARRAY = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
        @NULL_SHORT_ARRAY_ARRAY = Array.new(0) { Array.new(0, 0) }
        @NULL_INT_ARRAY = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @NULL_INT_ARRAY_ARRAY = Array.new(0) { Array.new(0, 0) }
        @NULL_INT_ARRAY_ARRAY_ARRAY = Array.new(0) { Array.new(0) { Array.new(0, 0) } }
        @NULL_FLOAT_ARRAY = (Array.new(0, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) }
    end

    def initialize
        jfields_org_allbinary_logic_NullUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_NullUtil_instance
    end

    def self.instance()
        NullUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_NullUtil_instance) ? @@jfields_org_allbinary_logic_NullUtil_instance : nil
    end

    def self.instance=(value)
        NullUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_NullUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_NullUtil_instance = NullUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullUtil.java_static_fields
            return NullUtil.const_get(name, false) if NullUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

