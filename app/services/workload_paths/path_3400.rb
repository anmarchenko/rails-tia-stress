# frozen_string_literal: true

module WorkloadPaths
  class Path3400
    INDEX = 3400
    MODEL_OFFSETS = [199, 25, 197, 35, 188].freeze
    SALT = 15186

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
