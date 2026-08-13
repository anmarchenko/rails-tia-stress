# frozen_string_literal: true

module WorkloadPaths
  class Path5660
    INDEX = 5660
    MODEL_OFFSETS = [4, 108, 59, 42, 69, 67, 158, 110, 149, 43, 53].freeze
    SALT = 76377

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
