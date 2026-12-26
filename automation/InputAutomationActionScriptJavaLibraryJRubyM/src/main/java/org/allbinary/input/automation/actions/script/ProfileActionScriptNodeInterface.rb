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
# package org.allbinary.input.automation.actions.script

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "javax/swing/tree/MutableTreeNode"
require "org/allbinary/data/tree/dom/DomNodeInterface"

module ::Org; module Allbinary; module Input; module Automation; module Actions; module Script

module ProfileActionScriptNodeInterface
    include ::Org::Allbinary::DataPackage::Tree::Dom::DomNodeInterface
    include MutableTreeNode
    

    def addCondition(profileActionConditionInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :addCondition, 1, -> { [ProfileActionScriptNodeInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(ProfileActionScriptNodeInterface)) end
    

    def removeCondition(profileActionConditionInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :removeCondition, 1, -> { [ProfileActionScriptNodeInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(ProfileActionScriptNodeInterface)) end
end

end; end; end; end; end; end

