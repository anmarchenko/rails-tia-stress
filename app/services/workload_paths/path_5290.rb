# frozen_string_literal: true

module WorkloadPaths
  class Path5290
    INDEX = 5290
    MODEL_OFFSETS = [105, 136, 145, 142, 116, 154, 89].freeze
    SALT = 12628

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
