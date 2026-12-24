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
# package org.allbinary.thread

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/thread/ABRunnable"

module ::Org; module Allbinary; module ThreadPackage

class NullABRunnable < ABRunnable
    

    def self.getInstance()
        return @@jfields_org_allbinary_thread_NullABRunnable_instance
    end
    

    def isRunning()
        java_monitor.synchronize do
        return false
        end
    end
    java_overload :isRunning, 0

    def self.instance()
        NullABRunnable.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_thread_NullABRunnable_instance) ? @@jfields_org_allbinary_thread_NullABRunnable_instance : nil
    end

    def self.instance=(value)
        NullABRunnable.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_thread_NullABRunnable_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_thread_NullABRunnable_instance = NullABRunnable.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullABRunnable.java_static_fields
            return NullABRunnable.const_get(name, false) if NullABRunnable.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullABRunnable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

