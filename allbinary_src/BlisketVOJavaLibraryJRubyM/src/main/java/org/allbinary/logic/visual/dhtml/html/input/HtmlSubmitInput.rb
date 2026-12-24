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
# package org.allbinary.logic.visual.dhtml.html.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/visual/dhtml/html/input/HtmlValueInput"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Html; module Input

class HtmlSubmitInput < HtmlValueInput
    

    def initialize(before, name, value, after)
        super(before, HtmlInputData.getInstance().SUBMIT, name, value, after)
    end
end

autoload :HtmlInputData, "org/allbinary/logic/visual/dhtml/html/input/HtmlInputData" unless const_defined?(:HtmlInputData, false)

end; end; end; end; end; end; end

