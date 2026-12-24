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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Java; module Bool

class BooleanFactory
    attr_accessor :TRUE, :FALSE, :TRUE_STRING, :FALSE_STRING, :YES, :NO

    def jfields_org_allbinary_logic_java_bool_BooleanFactory
        @TRUE = true
        @FALSE = false
        @TRUE_STRING = @TRUE.to_s
        @FALSE_STRING = @FALSE.to_s
        @YES = "yes"
        @NO = "no"
    end

    def initialize
        jfields_org_allbinary_logic_java_bool_BooleanFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_java_bool_BooleanFactory_instance
    end
    

    def toStringb(bool)
        if bool
            return @TRUE_STRING
        else
            return @FALSE_STRING
        end
    end

    def self.instance()
        BooleanFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_java_bool_BooleanFactory_instance) ? @@jfields_org_allbinary_logic_java_bool_BooleanFactory_instance : nil
    end

    def self.instance=(value)
        BooleanFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_java_bool_BooleanFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_java_bool_BooleanFactory_instance = BooleanFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BooleanFactory.java_static_fields
            return BooleanFactory.const_get(name, false) if BooleanFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    BooleanFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

