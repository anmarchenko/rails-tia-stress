# frozen_string_literal: true

module WorkloadPaths
  class Path3745
    INDEX = 3745
    MODEL_OFFSETS = [15, 172, 170, 171, 144, 175, 13, 146, 135].freeze
    SALT = 92004

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
