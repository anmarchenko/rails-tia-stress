# frozen_string_literal: true

module WorkloadPaths
  class Path0997
    INDEX = 997
    MODEL_OFFSETS = [180, 127, 196, 69, 82].freeze
    SALT = 99761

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
