# frozen_string_literal: true

module WorkloadPaths
  class Path3040
    INDEX = 3040
    MODEL_OFFSETS = [29, 176, 42, 39, 104, 18, 4].freeze
    SALT = 22519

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
