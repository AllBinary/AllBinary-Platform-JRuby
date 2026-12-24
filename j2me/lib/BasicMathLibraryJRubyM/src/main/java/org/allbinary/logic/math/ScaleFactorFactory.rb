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

class ScaleFactorFactory
    attr_accessor :DEFAULT_SCALE_FACTOR, :DEFAULT_SCALE_VALUE

    def jfields_org_allbinary_logic_math_ScaleFactorFactory
        @DEFAULT_SCALE_FACTOR = 10
        @DEFAULT_SCALE_VALUE = 1024
    end

    def initialize
        jfields_org_allbinary_logic_math_ScaleFactorFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_ScaleFactorFactory_instance
    end

    def self.instance()
        ScaleFactorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_ScaleFactorFactory_instance) ? @@jfields_org_allbinary_logic_math_ScaleFactorFactory_instance : nil
    end

    def self.instance=(value)
        ScaleFactorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_ScaleFactorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_ScaleFactorFactory_instance = ScaleFactorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScaleFactorFactory.java_static_fields
            return ScaleFactorFactory.const_get(name, false) if ScaleFactorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ScaleFactorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

