# frozen_string_literal: true

module WorkloadPaths
  class Path0867
    INDEX = 867
    MODEL_OFFSETS = [69, 14, 164, 60, 154, 165, 161, 127, 66].freeze
    SALT = 98333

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
