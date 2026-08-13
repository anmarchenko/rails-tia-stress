# frozen_string_literal: true

module WorkloadPaths
  class Path5428
    INDEX = 5428
    MODEL_OFFSETS = [105, 48, 27, 182].freeze
    SALT = 18622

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
