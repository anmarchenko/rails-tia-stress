# frozen_string_literal: true

module WorkloadPaths
  class Path0636
    INDEX = 636
    MODEL_OFFSETS = [35, 163, 72, 107, 42, 166, 134, 108, 53, 24, 172].freeze
    SALT = 88762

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
