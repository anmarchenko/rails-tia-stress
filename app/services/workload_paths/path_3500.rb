# frozen_string_literal: true

module WorkloadPaths
  class Path3500
    INDEX = 3500
    MODEL_OFFSETS = [74, 79, 99, 76, 85, 81, 185].freeze
    SALT = 77317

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
