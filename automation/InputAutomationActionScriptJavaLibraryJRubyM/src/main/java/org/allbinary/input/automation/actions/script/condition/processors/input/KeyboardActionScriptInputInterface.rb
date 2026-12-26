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
# package org.allbinary.input.automation.actions.script.condition.processors.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputInterface"

module ::Org; module Allbinary; module Input; module Automation; module Actions; module Script; module Condition; module Processors; module Input

module KeyboardActionScriptInputInterface
    include ProfileActionScriptInputInterface
    

    def getDelayBetweenKeys()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getDelayBetweenKeys, 0
    

    def getKeyArray()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getKeyArray, 0
    

    def isPress()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isPress, 0
    

    def isRelease()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isRelease, 0
    

    def isNormal()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isNormal, 0
    

    def setPress(press)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPress, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def setRelease(release)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setRelease, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def setNormal()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setNormal, 0
    

    def getText()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getText, 0
    

    def setText(text)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setText, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def log()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :log, 0
end

end; end; end; end; end; end; end; end; end

