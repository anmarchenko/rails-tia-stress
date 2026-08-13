# frozen_string_literal: true

module WorkloadPaths
  class Path5669
    INDEX = 5669
    MODEL_OFFSETS = [68, 52, 61, 0, 199, 2, 26, 112, 182, 20].freeze
    SALT = 14323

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
