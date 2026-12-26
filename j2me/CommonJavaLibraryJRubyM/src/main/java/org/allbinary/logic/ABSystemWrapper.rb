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

class ABSystemWrapper
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_ABSystemWrapper_instance
    end
    

    def arraycopy(src, srcPos, dest, destPos, length)
        ::JavaRuntime::Lang::System.arraycopy(src, srcPos, dest, destPos, length)
    end
    

    def currentTimeMillis()
        return (::Time.now.to_f * 1000).to_i
    end

    def self.instance()
        ABSystemWrapper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_ABSystemWrapper_instance) ? @@jfields_org_allbinary_logic_ABSystemWrapper_instance : nil
    end

    def self.instance=(value)
        ABSystemWrapper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_ABSystemWrapper_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_ABSystemWrapper_instance = ABSystemWrapper.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ABSystemWrapper.java_static_fields
            return ABSystemWrapper.const_get(name, false) if ABSystemWrapper.const_defined?(name, false)
            return nil
        end
        super
    end
end

require "java/lang/System"

begin
    ABSystemWrapper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

