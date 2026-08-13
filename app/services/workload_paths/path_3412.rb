# frozen_string_literal: true

module WorkloadPaths
  class Path3412
    INDEX = 3412
    MODEL_OFFSETS = [82, 58, 11, 168, 61, 116, 32, 188, 196, 44].freeze
    SALT = 58446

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
