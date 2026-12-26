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
# package org.allbinary.logic.communication.log.config

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config

class LoggingInitInfo
    

    def initialize()
    end
    

    # throws Exception
    def self.write()
        java_monitor.synchronize do
        begin
            @@hasRead = false
        rescue StandardError => e
            raise e
        end
        end
    end
    

    # throws Exception
    def self.read()
        java_monitor.synchronize do
        begin
        rescue StandardError => e
            raise e
        end
        end
    end
    

    def self.setHasRead(value)
        java_monitor.synchronize do
        @@hasRead = value
        end
    end
    

    # throws Exception
    def self.updateIfNeeded()
        java_monitor.synchronize do
        if !(@@hasRead)
            LoggingInitInfo.read()
            @@hasRead = true
            if @@logConfigInfoList == nil
                raise StandardError.new("Read Failed")
            end
        end
        end
    end
    

    def isValid()
        begin
            return true
        rescue StandardError => e
            return false
        end
    end
    

    def self.set(logConfigInfoList)
        java_monitor.synchronize do
        @@logConfigInfoList = logConfigInfoList
        end
    end
    

    # throws Exception
    def self.get()
        LoggingInitInfo.updateIfNeeded()
        return @@logConfigInfoList
    end
    

    # throws Exception
    def self.getTypeList()
        LoggingInitInfo.updateIfNeeded()
        allLogTypeVector = ::Org::Allbinary::Util::BasicArrayListD.new()
        size = @@logConfigInfoList.size()
        index = 0
        while index < size
            logConfigInfo = @@logConfigInfoList.objectArray[index]
            logTypeVector = logConfigInfo.getTypeVector()
            if logConfigInfo.isEnabled()
                allLogTypeVector.addAllList(logTypeVector)
            end
            index += 1
        end
        return allLogTypeVector
    end
    

    # throws Exception
    def getNumberOfLogConfigs()
        return @@logConfigInfoList.size()
    end
    

    def toString()
        begin
            return nil
        rescue StandardError => e
            return "Error"
        end
    end
    alias_method :to_s, :toString

    def self.logConfigInfoList()
        LoggingInitInfo.java_static_fields unless @java_static_fields_started
        return defined?(@@logConfigInfoList) ? @@logConfigInfoList : nil
    end

    def self.logConfigInfoList=(value)
        LoggingInitInfo.java_static_fields unless @java_static_fields_started
        @@logConfigInfoList = value
    end

    def self.hasRead()
        LoggingInitInfo.java_static_fields unless @java_static_fields_started
        return defined?(@@hasRead) ? @@hasRead : nil
    end

    def self.hasRead=(value)
        LoggingInitInfo.java_static_fields unless @java_static_fields_started
        @@hasRead = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        @@logConfigInfoList = nil
        @@hasRead = false
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LoggingInitInfo.java_static_fields
            return LoggingInitInfo.const_get(name, false) if LoggingInitInfo.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :LogConfig, "org/allbinary/logic/communication/log/config/LogConfig" unless const_defined?(:LogConfig, false)

begin
    LoggingInitInfo.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

