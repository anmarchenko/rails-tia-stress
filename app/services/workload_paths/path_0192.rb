# frozen_string_literal: true

module WorkloadPaths
  class Path0192
    INDEX = 192
    MODEL_OFFSETS = [135, 10, 187, 191, 172, 173, 166, 92].freeze
    SALT = 22625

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
