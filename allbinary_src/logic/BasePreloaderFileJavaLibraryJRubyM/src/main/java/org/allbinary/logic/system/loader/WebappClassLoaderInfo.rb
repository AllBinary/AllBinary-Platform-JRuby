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
# package org.allbinary.logic.system.loader

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Loader

class WebappClassLoaderInfo
    

    def initialize()
    end
    

    def self.setLoader(classLoader)
        java_monitor.synchronize do
        @@classLoader = classLoader
        end
    end
    

    def self.getLoader()
        java_monitor.synchronize do
        return @@classLoader
        end
    end

    def self.classLoader()
        WebappClassLoaderInfo.java_static_fields unless @java_static_fields_started
        return defined?(@@classLoader) ? @@classLoader : nil
    end

    def self.classLoader=(value)
        WebappClassLoaderInfo.java_static_fields unless @java_static_fields_started
        @@classLoader = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@classLoader = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            WebappClassLoaderInfo.java_static_fields
            return WebappClassLoaderInfo.const_get(name, false) if WebappClassLoaderInfo.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
require "java/lang/ClassLoader"

begin
    WebappClassLoaderInfo.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

