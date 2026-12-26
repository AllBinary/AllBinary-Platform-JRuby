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
# package org.allbinary.graphics.form.item.validation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/visitor/Visitor"

module ::Org; module Allbinary; module Graphics; module Form; module Item; module Validation

class TextItemUserIdentifierVisitor < ::Org::Allbinary::Logic::Util::Visitor::Visitor
    attr_accessor :logUtil

    def jfields_org_allbinary_graphics_form_item_validation_TextItemUserIdentifierVisitor
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end
    

    def initialize()
        super()
        jfields_org_allbinary_graphics_form_item_validation_TextItemUserIdentifierVisitor
    end
    

    def visit(anyType)
        value = anyType
        if value.length < 2
            charValue = value[0]
            stringValidationUtil = ::Org::Allbinary::Logic::StringPackage::StringValidationUtil.getInstance()
            if stringValidationUtil.isNumber(value)
                return ::Org::Allbinary::Logic::Java::Bool::BooleanFactory.getInstance().TRUE
            elsif self.isLetter(charValue)
                return ::Org::Allbinary::Logic::Java::Bool::BooleanFactory.getInstance().TRUE
            else
                begin
                    ::Org::Allbinary::Game::Input::TextNotificationUtil.getInstance().fireError("Only Letters & Numbers Allowed")
                rescue StandardError => e
                    commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                    @logUtil.put(commonStrings.EXCEPTION, self, commonStrings.VISIT, e)
                end
                return ::Org::Allbinary::Logic::Java::Bool::BooleanFactory.getInstance().FALSE
            end
        else
            return ::Org::Allbinary::Logic::Java::Bool::BooleanFactory.getInstance().FALSE
        end
    end
    java_overload :visit, 1, -> { [nil] } do |java_overload_args| true end
    

    def isLetter(charValue)
        value = (charValue).ord
        return (value > 64 && value < 91) || (value > 96 && value < 123)
    end
    java_overload :isLetter, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::String) && java_overload_args[0].length == 1 end
end

module ::Org; module Allbinary; module Game; module Input; autoload :TextNotificationUtil, "org/allbinary/game/input/TextNotificationUtil" unless const_defined?(:TextNotificationUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Java; module Bool; autoload :BooleanFactory, "org/allbinary/logic/java/bool/BooleanFactory" unless const_defined?(:BooleanFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringValidationUtil, "org/allbinary/logic/string/StringValidationUtil" unless const_defined?(:StringValidationUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

end; end; end; end; end; end

