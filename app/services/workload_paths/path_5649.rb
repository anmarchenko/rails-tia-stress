# frozen_string_literal: true

module WorkloadPaths
  class Path5649
    INDEX = 5649
    MODEL_OFFSETS = [134, 168, 131, 5, 116, 93, 48, 61, 143, 11].freeze
    SALT = 19427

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
