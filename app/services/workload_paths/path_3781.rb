# frozen_string_literal: true

module WorkloadPaths
  class Path3781
    INDEX = 3781
    MODEL_OFFSETS = [151, 105, 15, 121, 20, 186, 14, 58, 173, 180, 170, 78].freeze
    SALT = 95533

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
