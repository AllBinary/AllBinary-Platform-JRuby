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
# package org.allbinary.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/LayerManager"

module ::Org; module Allbinary; module Layer

class SingleLayerLayerManager < LayerManager
    

    def initialize()
        super(LayerManagerNoDebug.getInstance())
    end
end

autoload :LayerManagerNoDebug, "org/allbinary/layer/LayerManagerNoDebug" unless const_defined?(:LayerManagerNoDebug, false)

end; end; end

