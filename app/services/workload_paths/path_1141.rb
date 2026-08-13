# frozen_string_literal: true

module WorkloadPaths
  class Path1141
    INDEX = 1141
    MODEL_OFFSETS = [140, 79, 191, 1, 161, 53, 145].freeze
    SALT = 97757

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
