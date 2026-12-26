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
# package org.allbinary.device

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Device

class OpenGLESGraphicsCompositeFactory
    attr_accessor :openGLESGraphicsFactory

    def jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory
        @openGLESGraphicsFactory = OpenGLESGraphicsFactory.new()
    end

    def initialize
        jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory_instance
    end
    

    def set(openGLESGraphicsFactory)
        @openGLESGraphicsFactory = openGLESGraphicsFactory
    end
    

    def get()
        return @openGLESGraphicsFactory
    end

    def self.instance()
        OpenGLESGraphicsCompositeFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory_instance) ? @@jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory_instance : nil
    end

    def self.instance=(value)
        OpenGLESGraphicsCompositeFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_device_OpenGLESGraphicsCompositeFactory_instance = OpenGLESGraphicsCompositeFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLESGraphicsCompositeFactory.java_static_fields
            return OpenGLESGraphicsCompositeFactory.const_get(name, false) if OpenGLESGraphicsCompositeFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :OpenGLESGraphicsFactory, "org/allbinary/device/OpenGLESGraphicsFactory" unless const_defined?(:OpenGLESGraphicsFactory, false)

begin
    OpenGLESGraphicsCompositeFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

