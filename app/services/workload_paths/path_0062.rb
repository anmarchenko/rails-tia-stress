# frozen_string_literal: true

module WorkloadPaths
  class Path0062
    INDEX = 62
    MODEL_OFFSETS = [119, 61, 154, 2].freeze
    SALT = 34490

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
