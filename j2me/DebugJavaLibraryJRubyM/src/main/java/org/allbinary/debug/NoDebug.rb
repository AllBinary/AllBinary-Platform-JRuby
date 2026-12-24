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
# package org.allbinary.debug

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/debug/DebugInterface"

module ::Org; module Allbinary; module Debug

class NoDebug
    include DebugInterface
    

    def self.getInstance()
        return SINGLETON
    end
    

    def start()
    end
    java_overload :start, 0
    

    def stop()
    end
    java_overload :stop, 0
    

    def getMaxTime()
        return 10000
    end
    java_overload :getMaxTime, 0
    

    def getStartTime()
        return 0
    end
    java_overload :getStartTime, 0
    

    def isRunning()
        return false
    end
    java_overload :isRunning, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, NoDebug.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            NoDebug.java_static_fields
            return NoDebug.const_get(name, false) if NoDebug.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NoDebug.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

