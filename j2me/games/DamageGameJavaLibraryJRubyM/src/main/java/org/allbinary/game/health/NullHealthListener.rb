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
# package org.allbinary.game.health

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/health/HealthListenerInterface"

module ::Org; module Allbinary; module Game; module Health

class NullHealthListener
    include HealthListenerInterface
    

    def onHealthChange()
    end
    java_overload :onHealthChange, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_HEALTH_LISTENER, NullHealthListener.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_HEALTH_LISTENER].include?(name)
            NullHealthListener.java_static_fields
            return NullHealthListener.const_get(name, false) if NullHealthListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullHealthListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

