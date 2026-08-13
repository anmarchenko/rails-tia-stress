# frozen_string_literal: true

module WorkloadPaths
  class Path3662
    INDEX = 3662
    MODEL_OFFSETS = [110, 11, 166, 1, 86, 61, 62, 163, 103, 156].freeze
    SALT = 84963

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
