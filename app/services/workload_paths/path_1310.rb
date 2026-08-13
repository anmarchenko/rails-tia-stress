# frozen_string_literal: true

module WorkloadPaths
  class Path1310
    INDEX = 1310
    MODEL_OFFSETS = [151, 35, 172, 4, 157, 109, 44].freeze
    SALT = 16427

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
