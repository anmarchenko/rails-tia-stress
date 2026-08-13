# frozen_string_literal: true

module WorkloadPaths
  class Path5695
    INDEX = 5695
    MODEL_OFFSETS = [194, 185, 63, 94].freeze
    SALT = 12809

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
