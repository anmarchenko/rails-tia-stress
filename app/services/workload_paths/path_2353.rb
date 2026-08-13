# frozen_string_literal: true

module WorkloadPaths
  class Path2353
    INDEX = 2353
    MODEL_OFFSETS = [44, 152, 82, 138, 141, 91, 35, 187].freeze
    SALT = 86828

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
