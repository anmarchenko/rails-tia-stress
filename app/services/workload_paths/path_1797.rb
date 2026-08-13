# frozen_string_literal: true

module WorkloadPaths
  class Path1797
    INDEX = 1797
    MODEL_OFFSETS = [24, 165, 144, 196, 182, 104, 114, 54, 25, 154, 195, 109].freeze
    SALT = 45676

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
