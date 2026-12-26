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
# package org.allbinary.logic.system

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System

class PlatformAssetManager
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_PlatformAssetManager_instance
    end
    

    # throws Exception
    def getResourceAsStream(resource)
        resourceUtil = ::Org::Allbinary::DataPackage::Resource::ResourceUtil.getInstance()
        inputStream = resourceUtil.getResourceAsStream(resource)
        return inputStream
    end

    def self.instance()
        PlatformAssetManager.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_PlatformAssetManager_instance) ? @@jfields_org_allbinary_logic_system_PlatformAssetManager_instance : nil
    end

    def self.instance=(value)
        PlatformAssetManager.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_PlatformAssetManager_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_PlatformAssetManager_instance = PlatformAssetManager.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PlatformAssetManager.java_static_fields
            return PlatformAssetManager.const_get(name, false) if PlatformAssetManager.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end
module ::Org; module Allbinary; module DataPackage; module Resource; autoload :ResourceUtil, "org/allbinary/data/resource/ResourceUtil" unless const_defined?(:ResourceUtil, false); end; end; end; end

begin
    PlatformAssetManager.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

