# frozen_string_literal: true

module WorkloadPaths
  class Path3772
    INDEX = 3772
    MODEL_OFFSETS = [171, 78, 14, 136, 36, 199, 5, 195, 148, 154, 115].freeze
    SALT = 59736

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
