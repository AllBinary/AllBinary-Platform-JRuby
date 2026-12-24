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
# package org.allbinary.logic.math

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module MathPackage

class MathData
    attr_accessor :EQUALS, :PLUS, :GREATER_THAN, :MINUS, :DIVIDE, :MULTIPLY

    def jfields_org_allbinary_logic_math_MathData
        @EQUALS = nil unless instance_variable_defined?(:@EQUALS)
        @PLUS = "+"
        @GREATER_THAN = ">"
        @MINUS = nil unless instance_variable_defined?(:@MINUS)
        @DIVIDE = nil unless instance_variable_defined?(:@DIVIDE)
        @MULTIPLY = nil unless instance_variable_defined?(:@MULTIPLY)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_MathData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_math_MathData
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        @EQUALS = commonSeps.EQUALS
        @MINUS = commonSeps.DASH
        @DIVIDE = commonSeps.FORWARD_SLASH
        @MULTIPLY = ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().STAR
    end

    def self.instance()
        MathData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_MathData_instance) ? @@jfields_org_allbinary_logic_math_MathData_instance : nil
    end

    def self.instance=(value)
        MathData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_MathData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_MathData_instance = MathData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MathData.java_static_fields
            return MathData.const_get(name, false) if MathData.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end

begin
    MathData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

