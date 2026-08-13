# frozen_string_literal: true

module WorkloadPaths
  class Path5639
    INDEX = 5639
    MODEL_OFFSETS = [38, 106, 36, 88, 35, 137, 124, 153, 131, 32].freeze
    SALT = 86871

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
