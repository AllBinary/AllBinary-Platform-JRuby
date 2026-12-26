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
# package org.allbinary.logic.java.exception

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Java; module ExceptionPackage

#ActualPlatform
class ExceptionUtil
    attr_accessor :PRETEND_EXCEPTION, :NONE

    def jfields_org_allbinary_logic_java_exception_ExceptionUtil
        @PRETEND_EXCEPTION = StandardError.new("Not Really An Exception")
        @NONE = "No Stack Trace"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_java_exception_ExceptionUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_java_exception_ExceptionUtil
    end
    

    def getStackTrace(e)
        if e != nil
            bs = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            puts(e.full_message)
            output = bs.to_s
            if output != nil
                return JavaSemanticsText.new_string(output)
            end
        end
        return @NONE
    end

    def self.instance()
        ExceptionUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_java_exception_ExceptionUtil_instance) ? @@jfields_org_allbinary_logic_java_exception_ExceptionUtil_instance : nil
    end

    def self.instance=(value)
        ExceptionUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_java_exception_ExceptionUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_java_exception_ExceptionUtil_instance = ExceptionUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ExceptionUtil.java_static_fields
            return ExceptionUtil.const_get(name, false) if ExceptionUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end

begin
    ExceptionUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

