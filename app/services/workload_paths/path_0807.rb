# frozen_string_literal: true

module WorkloadPaths
  class Path0807
    INDEX = 807
    MODEL_OFFSETS = [32, 112, 66, 149, 80, 52, 40, 41, 108, 116, 39, 6].freeze
    SALT = 63107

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
