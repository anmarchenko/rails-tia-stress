# frozen_string_literal: true

module WorkloadPaths
  class Path2975
    INDEX = 2975
    MODEL_OFFSETS = [146, 165, 16, 35, 57, 197, 174, 4].freeze
    SALT = 49223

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
