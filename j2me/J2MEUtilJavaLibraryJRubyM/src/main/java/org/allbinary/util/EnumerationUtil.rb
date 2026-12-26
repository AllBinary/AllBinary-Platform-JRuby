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
# package org.allbinary.util

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"

module ::Org; module Allbinary; module Util

#ArkTs does not have this.  So this is for the ArkTs build.
class EnumerationUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_util_EnumerationUtil_instance
    end
    

    def hasMoreElements(enumeration)
        return enumeration.hasMoreElements()
    end
    

    def nextElement(enumeration)
        return enumeration.nextElement()
    end
    

    def getAsArray(enumeration)
        basicArrayList = BasicArrayListD.new()
        while self.hasMoreElements(enumeration)
            basicArrayList.add(self.nextElement(enumeration))
        end
        return basicArrayList.toArray()
    end

    def self.instance()
        EnumerationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_util_EnumerationUtil_instance) ? @@jfields_org_allbinary_util_EnumerationUtil_instance : nil
    end

    def self.instance=(value)
        EnumerationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_util_EnumerationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_util_EnumerationUtil_instance = EnumerationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            EnumerationUtil.java_static_fields
            return EnumerationUtil.const_get(name, false) if EnumerationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :Enumeration, "java/util/Enumeration" unless const_defined?(:Enumeration, false); end; end
autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false)
autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false)

begin
    EnumerationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

