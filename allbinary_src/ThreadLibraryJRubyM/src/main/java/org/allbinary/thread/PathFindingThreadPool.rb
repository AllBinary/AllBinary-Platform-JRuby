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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/thread/ThreadPool"

module ::Org; module Allbinary; module ThreadPackage

#This is mainly for network communications.
class PathFindingThreadPool < ThreadPool
    

    def self.getInstance()
        return @@jfields_org_allbinary_thread_PathFindingThreadPool_instance
    end
    

    def initialize(poolName, numThreads, priority)
        super(poolName, numThreads, ThreadPool::NORMAL_PRIORITY)
    end
    

    def runTaskWithPriority(task)
        PathFindingThreadPool.superclass.java_super_method(:runTaskWithPriority, 1).bind(self).call(task)
    end
    java_overload :runTaskWithPriority, 1, -> { [PriorityRunnable] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(PriorityRunnable)) end
    

    def runTask(task)
        PathFindingThreadPool.superclass.java_super_method(:runTask, 1).bind(self).call(task)
    end
    java_overload :runTask, 1, -> { [::JavaRuntime::Lang::Runnable] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Lang::Runnable)) end
    

    def startTask(task)
    end
    java_overload :startTask, 1, -> { [::JavaRuntime::Lang::Runnable] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Lang::Runnable)) end
    

    def completedTask(task)
    end
    java_overload :completedTask, 1, -> { [::JavaRuntime::Lang::Runnable] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Lang::Runnable)) end

    def self.instance()
        PathFindingThreadPool.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_thread_PathFindingThreadPool_instance) ? @@jfields_org_allbinary_thread_PathFindingThreadPool_instance : nil
    end

    def self.instance=(value)
        PathFindingThreadPool.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_thread_PathFindingThreadPool_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_thread_PathFindingThreadPool_instance = PathFindingThreadPool.new("PathFinding", 1, 1)
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PathFindingThreadPool.java_static_fields
            return PathFindingThreadPool.const_get(name, false) if PathFindingThreadPool.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :PriorityRunnable, "org/allbinary/thread/PriorityRunnable" unless const_defined?(:PriorityRunnable, false)
require "java/lang/Runnable"

begin
    PathFindingThreadPool.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

