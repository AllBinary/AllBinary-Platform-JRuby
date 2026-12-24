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
# package org.allbinary.graphics

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics

class ScreenCaptureFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_ScreenCaptureFactory_instance
    end

    def self.instance()
        ScreenCaptureFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_ScreenCaptureFactory_instance) ? @@jfields_org_allbinary_graphics_ScreenCaptureFactory_instance : nil
    end

    def self.instance=(value)
        ScreenCaptureFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_ScreenCaptureFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_ScreenCaptureFactory_instance = ScreenCaptureNoneFactory.getInstance()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScreenCaptureFactory.java_static_fields
            return ScreenCaptureFactory.const_get(name, false) if ScreenCaptureFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ScreenCapture, "org/allbinary/graphics/ScreenCapture" unless const_defined?(:ScreenCapture, false)
autoload :ScreenCaptureNoneFactory, "org/allbinary/graphics/ScreenCaptureNoneFactory" unless const_defined?(:ScreenCaptureNoneFactory, false)

begin
    ScreenCaptureFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

