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
# package org.allbinary.game

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/IntermissionEnableListenerInterface"

module ::Org; module Allbinary; module Game

class NullIntermissionEnableListener
    include IntermissionEnableListenerInterface
    

    def self.getInstance()
        return SINGLETON
    end
    

    def initialize()
    end
    

    def notifyIntermission(enable)
    end
    java_overload :notifyIntermission, 1

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, NullIntermissionEnableListener.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            NullIntermissionEnableListener.java_static_fields
            return NullIntermissionEnableListener.const_get(name, false) if NullIntermissionEnableListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullIntermissionEnableListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

