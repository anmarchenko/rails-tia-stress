# frozen_string_literal: true

module WorkloadPaths
  class Path3736
    INDEX = 3736
    MODEL_OFFSETS = [178, 98, 79, 199, 102, 43, 52, 104, 135, 160].freeze
    SALT = 87165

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
