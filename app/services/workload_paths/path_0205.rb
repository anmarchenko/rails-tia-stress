# frozen_string_literal: true

module WorkloadPaths
  class Path0205
    INDEX = 205
    MODEL_OFFSETS = [4, 149, 61, 42, 87, 167, 27, 190, 156, 83, 109].freeze
    SALT = 25661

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
