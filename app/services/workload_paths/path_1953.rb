# frozen_string_literal: true

module WorkloadPaths
  class Path1953
    INDEX = 1953
    MODEL_OFFSETS = [138, 108, 152, 98].freeze
    SALT = 10569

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
