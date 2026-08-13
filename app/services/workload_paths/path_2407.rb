# frozen_string_literal: true

module WorkloadPaths
  class Path2407
    INDEX = 2407
    MODEL_OFFSETS = [6, 1, 186, 114, 50, 156].freeze
    SALT = 96316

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
