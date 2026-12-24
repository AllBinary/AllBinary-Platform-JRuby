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
# package org.allbinary.thread

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module ThreadPackage

class SoundThreadPool
    

    def self.getInstance()
        return @@jfields_org_allbinary_thread_SoundThreadPool_instance
    end

    def self.instance()
        SoundThreadPool.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_thread_SoundThreadPool_instance) ? @@jfields_org_allbinary_thread_SoundThreadPool_instance : nil
    end

    def self.instance=(value)
        SoundThreadPool.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_thread_SoundThreadPool_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_thread_SoundThreadPool_instance = ThreadPool.new("Sound", 1, ThreadPool::NORMAL_PRIORITY)
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SoundThreadPool.java_static_fields
            return SoundThreadPool.const_get(name, false) if SoundThreadPool.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ThreadPool, "org/allbinary/thread/ThreadPool" unless const_defined?(:ThreadPool, false)

begin
    SoundThreadPool.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

