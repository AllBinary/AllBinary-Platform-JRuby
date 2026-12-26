# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.platform

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Platform

class OpenGLResources
    

    def self.getInstance()
        return @@jfields_org_platform_OpenGLResources_instance
    end
    

    def init()
    end
    

    def isExcluded(name)
        raise RuntimeError.new()
    end
    

    def getIdentifier(name, defType, defPackage)
        raise RuntimeError.new()
    end
    

    # throws Exception
    def openRawResource(id)
        raise RuntimeError.new()
    end
    

    # throws Exception
    def openRawResourceFromName(resourceName)
        raise RuntimeError.new()
    end
    

    # throws Exception
    def getResourceAsStream(resourceName)
        raise RuntimeError.new()
    end
    

    def getPackageName()
        raise RuntimeError.new()
    end

    def self.instance()
        OpenGLResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_platform_OpenGLResources_instance) ? @@jfields_org_platform_OpenGLResources_instance : nil
    end

    def self.instance=(value)
        OpenGLResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_platform_OpenGLResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_platform_OpenGLResources_instance = OpenGLResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLResources.java_static_fields
            return OpenGLResources.const_get(name, false) if OpenGLResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end

begin
    OpenGLResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end

