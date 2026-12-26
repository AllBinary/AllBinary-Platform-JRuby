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
# package org.allbinary.input.automation.module.game

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Rectangle"
require "org/allbinary/input/automation/module/InputAutomationActionInterface"

module ::Org; module Allbinary; module Input; module Automation; module ModulePackage; module Game

module BasicGameInputAutomationActionInterface
    include ::Org::Allbinary::Input::Automation::ModulePackage::InputAutomationActionInterface
    

    # throws Exception
    def attack(rectangle)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :attack, 1, -> { [nil] } do |java_overload_args| true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) end
    

    # throws Exception
    def target(rectangle)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :target, 1, -> { [nil] } do |java_overload_args| true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) end
end

end; end; end; end; end; end

