# frozen_string_literal: true

module WorkloadPaths
  class Path2997
    INDEX = 2997
    MODEL_OFFSETS = [186, 42, 112, 95, 196, 157, 68, 199, 52].freeze
    SALT = 98443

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
