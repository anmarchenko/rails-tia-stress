# frozen_string_literal: true

module WorkloadPaths
  class Path0767
    INDEX = 767
    MODEL_OFFSETS = [185, 165, 141, 166, 130, 83, 175, 184].freeze
    SALT = 65686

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
