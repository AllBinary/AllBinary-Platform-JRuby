# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.displayable.screen

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Displayable; module Screen

class DisplayPointScalar
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_displayable_screen_DisplayPointScalar_instance
    end
    

    def initialize()
    end
    

    def processX(value)
        return value
    end
    

    def processY(value)
        return value
    end
    

    def process(point)
        return point
    end

    def self.instance()
        DisplayPointScalar.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_displayable_screen_DisplayPointScalar_instance) ? @@jfields_org_allbinary_graphics_displayable_screen_DisplayPointScalar_instance : nil
    end

    def self.instance=(value)
        DisplayPointScalar.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_displayable_screen_DisplayPointScalar_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_displayable_screen_DisplayPointScalar_instance = DisplayPointScalar.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DisplayPointScalar.java_static_fields
            return DisplayPointScalar.const_get(name, false) if DisplayPointScalar.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :DisplayInfoSingleton, "org/allbinary/graphics/displayable/DisplayInfoSingleton" unless const_defined?(:DisplayInfoSingleton, false); end; end; end; end

begin
    DisplayPointScalar.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

