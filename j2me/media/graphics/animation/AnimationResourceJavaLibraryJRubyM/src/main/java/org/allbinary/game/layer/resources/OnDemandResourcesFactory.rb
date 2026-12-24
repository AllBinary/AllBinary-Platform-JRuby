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
# package org.allbinary.game.layer.resources

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Resources

class OnDemandResourcesFactory
    

    def size()
        return 0
    end
    

    def remove(layerId)
        return OnDemandResources::NULL_ON_DEMAND_RESOURCES
    end
end

autoload :OnDemandResources, "org/allbinary/game/layer/resources/OnDemandResources" unless const_defined?(:OnDemandResources, false)

end; end; end; end; end

