# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.osgi.framework

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Osgi; module Framework

class NullServiceReferenceFactory
    attr_accessor :NULL_SERVICE_REFERENCE

    def jfields_org_osgi_framework_NullServiceReferenceFactory
        @NULL_SERVICE_REFERENCE = NullServiceReference.new()
    end

    def initialize
        jfields_org_osgi_framework_NullServiceReferenceFactory
    end
    

    def self.getInstance()
        return @@jfields_org_osgi_framework_NullServiceReferenceFactory_instance
    end

    def self.instance()
        NullServiceReferenceFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_osgi_framework_NullServiceReferenceFactory_instance) ? @@jfields_org_osgi_framework_NullServiceReferenceFactory_instance : nil
    end

    def self.instance=(value)
        NullServiceReferenceFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_osgi_framework_NullServiceReferenceFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_osgi_framework_NullServiceReferenceFactory_instance = NullServiceReferenceFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullServiceReferenceFactory.java_static_fields
            return NullServiceReferenceFactory.const_get(name, false) if NullServiceReferenceFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :NullServiceReference, "org/osgi/framework/NullServiceReference" unless const_defined?(:NullServiceReference, false)

begin
    NullServiceReferenceFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

