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
# package org.allbinary.input.automation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Point"
# require "java/awt/Rectangle"

module ::Org; module Allbinary; module Input; module Automation

class PointHelper
    

    def initialize()
    end
    

    def self.getCenterPoint(rectangle)
        x = rectangle.getX() + rectangle.getWidth() / @@jfields_org_allbinary_input_automation_PointHelper_two
        y = rectangle.getY() + rectangle.getHeight() / @@jfields_org_allbinary_input_automation_PointHelper_two
        return PointFactory.getInstance((x).java_d2i, (y).java_d2i)
    end

    def self.two()
        PointHelper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_automation_PointHelper_two) ? @@jfields_org_allbinary_input_automation_PointHelper_two : nil
    end

    def self.two=(value)
        PointHelper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_automation_PointHelper_two = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        @@jfields_org_allbinary_input_automation_PointHelper_two = 2.0
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PointHelper.java_static_fields
            return PointHelper.const_get(name, false) if PointHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :PointFactory, "org/allbinary/input/automation/PointFactory" unless const_defined?(:PointFactory, false)

begin
    PointHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

