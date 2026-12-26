# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"

module ::Org; module Allbinary; module Logic

class VectorUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_VectorUtil_instance
    end
    

    def getSize(anyType)
        vector = anyType
        return vector.size()
    end
    

    def elementAt(anyType, index)
        vector = anyType
        return vector.elementAt(index)
    end

    def self.instance()
        VectorUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_VectorUtil_instance) ? @@jfields_org_allbinary_logic_VectorUtil_instance : nil
    end

    def self.instance=(value)
        VectorUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_VectorUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_VectorUtil_instance = VectorUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            VectorUtil.java_static_fields
            return VectorUtil.const_get(name, false) if VectorUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :Vector, "java/util/Vector" unless const_defined?(:Vector, false); end; end

begin
    VectorUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

