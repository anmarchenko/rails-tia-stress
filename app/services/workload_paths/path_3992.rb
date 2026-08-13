# frozen_string_literal: true

module WorkloadPaths
  class Path3992
    INDEX = 3992
    MODEL_OFFSETS = [182, 92, 191, 186, 156, 12, 32, 145, 38, 35].freeze
    SALT = 95226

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
