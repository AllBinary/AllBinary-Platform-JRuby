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
# package org.allbinary.android

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Android

class AndroidInfoFactory
    attr_accessor :version

    def jfields_org_allbinary_android_AndroidInfoFactory
        @version = JavaSemanticsText.parse_int(::Android::Os::Build::VERSION.SDK, 10, 32)
    end

    def initialize
        jfields_org_allbinary_android_AndroidInfoFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_android_AndroidInfoFactory_instance
    end
    

    def getVersion()
        return @version
    end

    def self.instance()
        AndroidInfoFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_android_AndroidInfoFactory_instance) ? @@jfields_org_allbinary_android_AndroidInfoFactory_instance : nil
    end

    def self.instance=(value)
        AndroidInfoFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_android_AndroidInfoFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_android_AndroidInfoFactory_instance = AndroidInfoFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AndroidInfoFactory.java_static_fields
            return AndroidInfoFactory.const_get(name, false) if AndroidInfoFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Android; module Os; autoload :Build, "android/os/Build" unless const_defined?(:Build, false); end; end

begin
    AndroidInfoFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

