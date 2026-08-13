# frozen_string_literal: true

module WorkloadPaths
  class Path5943
    INDEX = 5943
    MODEL_OFFSETS = [15, 198, 100, 56, 96, 142, 19].freeze
    SALT = 73322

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
